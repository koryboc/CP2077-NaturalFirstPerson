module NaturalFirstPerson

public class NaturalFirstPersonSystem extends ScriptableSystem {
  private let player: wref<PlayerPuppet>;
  private let config: ref<NaturalFirstPersonConfig>;
  private persistent let savedSettings: ref<NaturalSavedSettings>;
  private let configSource: String;
  private let situationReader: ref<NaturalSituationReader>;
  private let input: ref<NaturalInput>;
  private let camera: ref<NaturalCamera>;
  private let debug: ref<NaturalDebug>;
  private let tick: ref<NaturalFirstPersonTick>;
  private let menuListener: ref<CallbackHandle>;
  private let photoModeListener: ref<CallbackHandle>;
  private let lastSituation: NaturalSituation;
  private let running: Bool;
  private let scheduled: Bool;
  private let inMenu: Bool;
  private let inPhotoMode: Bool;
  private let toggledOff: Bool;
  private let shutDown: Bool;
  private let lastDebugSetting: Bool;
  private let debugVisible: Bool;
  private let lastTime: Float;

  public static func Lookup(game: GameInstance) -> ref<NaturalFirstPersonSystem> {
    let container = GameInstance.GetScriptableSystemsContainer(game);
    return IsDefined(container) ? container.Get(n"NaturalFirstPerson.NaturalFirstPersonSystem") as NaturalFirstPersonSystem : null;
  }

  private func OnAttach() -> Void {
    this.ReadConfig();
    this.situationReader = new NaturalSituationReader();
    this.input = new NaturalInput();
    this.camera = NaturalCamera.Create();
    this.debug = NaturalDebug.Create();
    this.tick = new NaturalFirstPersonTick();
    this.tick.system = this;
    ListenNaturalSettings(this, true);
  }

  private func OnDetach() -> Void {
    this.running = false;
    ListenNaturalSettings(this, false);
    this.debug.Hide();
  }

  public cb func OnModSettingsChange() -> Void {
    this.ReadConfig();
    this.debug.Event("settings changed");
    if !this.IsEnabled() {
      this.Disable();
    }
  }

  public func OnPlayerAttached(player: ref<PlayerPuppet>) -> Void {
    this.player = player;
    player.naturalFirstPersonSystem = this;
    this.ReadConfig();
    for action in NaturalInput.FreeLookActions() {
      player.UnregisterInputListener(player, action);
      player.RegisterInputListener(player, action);
    }
    player.RegisterInputListener(this, n"NaturalFirstPerson_FreeLook");
    player.RegisterInputListener(this, n"NaturalFirstPerson_Toggle");
    player.RegisterInputListener(this, n"NaturalFirstPerson_Debug");

    let blackboards = GameInstance.GetBlackboardSystem(this.GetGameInstance());
    let ui = blackboards.Get(GetAllBlackboardDefs().UI_System);
    if IsDefined(ui) && !IsDefined(this.menuListener) {
      this.menuListener = ui.RegisterListenerBool(GetAllBlackboardDefs().UI_System.IsInMenu, this, n"OnMenuChanged");
    }
    let photoBoard = blackboards.Get(GetAllBlackboardDefs().PhotoMode);
    if IsDefined(photoBoard) && !IsDefined(this.photoModeListener) {
      this.photoModeListener = photoBoard.RegisterListenerBool(GetAllBlackboardDefs().PhotoMode.IsActive, this, n"OnPhotoModeChanged");
    }

    this.inMenu = false;
    this.inPhotoMode = false;
    this.situationReader.Reset();
    this.input.Clear();
    this.lastTime = this.Now();
    this.running = true;
    this.debug.Event("player attached");
    if !this.scheduled {
      this.ScheduleTick();
    }
  }

  public func OnPlayerDetached(player: ref<PlayerPuppet>) -> Void {
    if IsDefined(player) {
      player.UnregisterInputListener(this);
      player.naturalFirstPersonSystem = null;
    }
    let blackboards = GameInstance.GetBlackboardSystem(this.GetGameInstance());
    if IsDefined(this.menuListener) {
      let ui = blackboards.Get(GetAllBlackboardDefs().UI_System);
      if IsDefined(ui) {
        ui.UnregisterListenerBool(GetAllBlackboardDefs().UI_System.IsInMenu, this.menuListener);
      }
      this.menuListener = null;
    }
    if IsDefined(this.photoModeListener) {
      let photoBoard = blackboards.Get(GetAllBlackboardDefs().PhotoMode);
      if IsDefined(photoBoard) {
        photoBoard.UnregisterListenerBool(GetAllBlackboardDefs().PhotoMode.IsActive, this.photoModeListener);
      }
      this.photoModeListener = null;
    }
    this.running = false;
    this.camera.Detach();
    this.debug.Hide();
    this.player = null;
  }

  protected cb func OnAction(action: ListenerAction, consumer: ListenerActionConsumer) -> Bool {
    let name = ListenerAction.GetName(action);
    if Equals(name, n"NaturalFirstPerson_Toggle") {
      this.OnToggleKey(action);
    } else if Equals(name, n"NaturalFirstPerson_FreeLook") {
      this.OnFreeLookKey(action);
    } else if Equals(name, n"NaturalFirstPerson_Debug") {
      this.OnDebugKey(action);
    }
    return false;
  }

  private func OnToggleKey(action: ListenerAction) -> Void {
    if !this.config.enabled || !ListenerAction.IsButtonJustReleased(action) {
      return;
    }
    this.toggledOff = !this.toggledOff;
    if this.toggledOff {
      this.Disable();
    }
    this.debug.Event(this.toggledOff ? "toggle: off" : "toggle: on");
    if this.toggledOff {
      this.Notify(n"NaturalFirstPerson-Notify-Off", "Natural First Person: off");
    } else {
      this.Notify(n"NaturalFirstPerson-Notify-On", "Natural First Person: on");
    }
  }

  private func OnFreeLookKey(action: ListenerAction) -> Void {
    if !this.IsEnabled() || !this.config.freeLookEnabled || this.inMenu || this.inPhotoMode {
      return;
    }
    let type = ListenerAction.GetType(action);
    if Equals(type, gameinputActionType.BUTTON_PRESSED) {
      this.input.ReadInvert(this.GetGameInstance());
      this.camera.RequestFreeLook();
      this.debug.ResetCameraInputs();
      this.debug.Event("free look key down");
    } else if Equals(type, gameinputActionType.BUTTON_RELEASED) {
      this.camera.StopFreeLook(false, this.config.freeLookReturnTime);
      this.debug.Event("free look key up");
    }
  }

  private func OnDebugKey(action: ListenerAction) -> Void {
    if this.config.debugHotkey && ListenerAction.IsButtonJustReleased(action) {
      this.debugVisible = !this.debugVisible;
    }
  }

  public func OnFreeLookAction(player: ref<PlayerPuppet>, action: ListenerAction, consumer: ListenerActionConsumer) -> Void {
    if player != this.player || !this.IsEnabled() {
      return;
    }
    if !this.camera.IsFreeLookActive() {
      return;
    }
    let name = ListenerAction.GetName(action);
    if Equals(name, n"mouse_left") && this.camera.IsFreeLookEngaged() {
      if ListenerAction.GetValue(action) > 0.0 {
        this.camera.StopFreeLook(true, 0.0);
        this.debug.Event("free look aborted");
      }
      return;
    }
    if this.input.Feed(name, ListenerAction.GetValue(action)) {
      this.debug.OnCameraInput();
      ListenerActionConsumer.ConsumeSingleAction(consumer);
    }
  }

  protected cb func OnMenuChanged(inMenu: Bool) -> Bool {
    this.inMenu = inMenu;
    if inMenu {
      this.Pause();
    }
    this.debug.Event(inMenu ? "menu opened" : "menu closed");
    return false;
  }

  protected cb func OnPhotoModeChanged(active: Bool) -> Bool {
    this.inPhotoMode = active;
    if active {
      this.Pause();
    }
    this.debug.Event(active ? "photo mode on" : "photo mode off");
    return false;
  }

  public func OnTick() -> Void {
    this.scheduled = false;
    if !this.running {
      return;
    }
    let now = this.Now();
    this.debug.OnTick(now);
    this.Update(now);
    this.RefreshDebug(now);
    this.ScheduleTick();
  }

  private func ScheduleTick() -> Void {
    let delaySystem = GameInstance.GetDelaySystem(this.GetGameInstance());
    if !IsDefined(delaySystem) {
      return;
    }
    delaySystem.DelayCallback(this.tick, 0.01, false);
    this.scheduled = true;
  }

  private func Update(now: Float) -> Void {
    let delta = ClampF(now - this.lastTime, 0.0, 0.10);
    this.lastTime = now;

    if !this.IsEnabled() {
      if !this.shutDown {
        this.Disable();
      }
      return;
    }
    this.shutDown = false;
    if this.inMenu || this.inPhotoMode {
      return;
    }

    let player = this.player;
    if !IsDefined(player) {
      return;
    }
    let situation = this.situationReader.Read(player, this.config);
    if NotEquals(situation.inAir, this.lastSituation.inAir) {
      this.debug.Event(situation.inAir ? "left the ground" : "landed");
    }
    this.lastSituation = situation;
    let wasPending = this.camera.IsFreeLookPending();
    let wasEngaged = this.camera.IsFreeLookEngaged();
    let wasOwned = this.camera.IsOwned();
    let undone = this.camera.UndoCount();
    this.camera.Update(player, situation, this.config, this.input, delta);
    if this.camera.UndoCount() != undone {
      this.debug.Event("own offset undone at " + NaturalDebugRows.Angle(this.camera.EnginePitch()));
    }
    if NotEquals(wasOwned, this.camera.IsOwned()) {
      this.debug.Event(this.OwnershipEvent(situation));
    }
    if !wasEngaged && this.camera.IsFreeLookEngaged() {
      this.debug.Event("free look active");
    } else if wasPending && !this.camera.IsFreeLookPending() && !this.camera.IsFreeLookEngaged() {
      this.debug.Event("free look blocked");
    }
  }

  private func Disable() -> Void {
    this.camera.Shutdown();
    this.situationReader.Reset();
    this.input.Clear();
    this.shutDown = true;
  }

  private func Pause() -> Void {
    this.camera.Pause();
    this.input.Clear();
  }

  private func RefreshDebug(now: Float) -> Void {
    if !this.debugVisible {
      this.debug.Hide();
      return;
    }
    if !this.debug.ShouldRefresh(now) {
      return;
    }
    let rows = new NaturalDebugRows();
    rows.Add("Mod", !this.config.enabled ? "off in settings" : this.toggledOff ? "off by toggle" : "on");
    rows.Add("Settings", "from " + this.configSource);
    this.camera.AddCameraRow(rows, this.lastSituation);
    NaturalSituationReader.AddPlayerRows(rows, this.lastSituation);
    this.camera.AddStatus(rows, this.config.freeLookEnabled, this.debug.CameraInputs());
    this.debug.AddTiming(rows);
    this.debug.Show(rows);
  }

  private func ReadConfig() -> Void {
    this.config = new NaturalFirstPersonConfig();
    if NaturalSettingsMenuAvailable() {
      if !IsDefined(this.savedSettings) {
        this.savedSettings = new NaturalSavedSettings();
      }
      this.savedSettings.Capture(this.config);
      this.configSource = "Mod Settings";
    } else if IsDefined(this.savedSettings) && this.savedSettings.saved {
      this.savedSettings.ApplyTo(this.config);
      this.configSource = "save";
    } else {
      this.configSource = "defaults";
    }
    if NotEquals(this.config.debugHud, this.lastDebugSetting) {
      this.lastDebugSetting = this.config.debugHud;
      this.debugVisible = this.config.debugHud;
    }
  }

  private func OwnershipEvent(situation: NaturalSituation) -> String {
    let angle = " at " + NaturalDebugRows.Angle(this.camera.EnginePitch());
    if this.camera.IsOwned() {
      return "took camera" + angle;
    }
    if !situation.cameraAvailable {
      return "handed back: " + NaturalSituationReader.HandOverText(situation.handOver) + angle;
    }
    return (situation.weaponGuard ? "handed back: weapon" : "handed back: angle") + angle;
  }

  private func IsEnabled() -> Bool {
    return this.config.enabled && !this.toggledOff;
  }

  private func Notify(key: CName, fallback: String) -> Void {
    if !IsDefined(this.player) {
      return;
    }
    let text = GetLocalizedTextByKey(key);
    if StrLen(text) == 0 || Equals(text, NameToString(key)) {
      text = fallback;
    }
    this.player.SetWarningMessage(text);
  }

  private func Now() -> Float {
    return EngineTime.ToFloat(GameInstance.GetSimTime(this.GetGameInstance()));
  }
}

public class NaturalFirstPersonTick extends DelayCallback {
  public let system: wref<NaturalFirstPersonSystem>;

  public func Call() -> Void {
    if IsDefined(this.system) {
      this.system.OnTick();
    }
  }
}

@wrapMethod(HUDManager)
private final func PlayerAttachedCallback(playerPuppet: ref<GameObject>) -> Void {
  wrappedMethod(playerPuppet);
  let player = playerPuppet as PlayerPuppet;
  if !IsDefined(player) || player.IsReplacer() {
    return;
  }
  let system = NaturalFirstPersonSystem.Lookup(player.GetGame());
  if IsDefined(system) {
    system.OnPlayerAttached(player);
  }
}

@wrapMethod(HUDManager)
private final func PlayerDetachedCallback(playerPuppet: ref<GameObject>) -> Void {
  let player = playerPuppet as PlayerPuppet;
  if IsDefined(player) {
    let system = NaturalFirstPersonSystem.Lookup(player.GetGame());
    if IsDefined(system) {
      system.OnPlayerDetached(player);
    }
  }
  wrappedMethod(playerPuppet);
}
