module NaturalFirstPerson

public class NaturalInput {
  private let mouseDX: Float;
  private let mouseDY: Float;
  private let stickX: Float;
  private let stickY: Float;
  private let mouseFlipX: Bool;
  private let mouseFlipY: Bool;
  private let stickFlipX: Bool;
  private let stickFlipY: Bool;

  public static func CameraActions() -> array<CName> {
    return [
      n"CameraMouseX",
      n"CameraMouseY",
      n"CameraX",
      n"CameraY",
      n"right_stick_x",
      n"right_stick_y",
      n"mouse_left"
    ];
  }

  public func Feed(name: CName, value: Float) -> Bool {
    if Equals(name, n"CameraMouseX") {
      this.mouseDX += value;
    } else if Equals(name, n"CameraMouseY") {
      this.mouseDY += value;
    } else if Equals(name, n"CameraX") || Equals(name, n"right_stick_x") {
      this.stickX = value;
    } else if Equals(name, n"CameraY") || Equals(name, n"right_stick_y") {
      this.stickY = value;
    } else {
      return false;
    }
    return true;
  }

  public func ReadFlip(game: GameInstance) -> Void {
    let settings = GameInstance.GetSettingsSystem(game);
    this.mouseFlipX = this.ReadFlipSetting(settings, n"/controls/fppcameramouse", n"FPP_MouseInvertX");
    this.mouseFlipY = this.ReadFlipSetting(settings, n"/controls/fppcameramouse", n"FPP_MouseInvertY");
    this.stickFlipX = this.ReadFlipSetting(settings, n"/controls/fppcamerapad", n"FPP_PadInvertX");
    this.stickFlipY = this.ReadFlipSetting(settings, n"/controls/fppcamerapad", n"FPP_PadInvertY");
  }

  public func Clear() -> Void {
    this.mouseDX = 0.0;
    this.mouseDY = 0.0;
    this.stickX = 0.0;
    this.stickY = 0.0;
  }

  public func ClearMouse() -> Void {
    this.mouseDX = 0.0;
    this.mouseDY = 0.0;
  }

  public func MouseTurn() -> Float {
    return this.mouseFlipX ? -this.mouseDX : this.mouseDX;
  }

  public func MousePitch() -> Float {
    return this.mouseFlipY ? -this.mouseDY : this.mouseDY;
  }

  public func StickTurn() -> Float {
    return this.stickFlipX ? -this.stickX : this.stickX;
  }

  public func StickPitch() -> Float {
    return this.stickFlipY ? -this.stickY : this.stickY;
  }

  private func ReadFlipSetting(settings: ref<UserSettings>, group: CName, name: CName) -> Bool {
    let setting = settings.GetVar(group, name) as ConfigVarBool;
    return IsDefined(setting) && setting.GetValue();
  }
}

@wrapMethod(PlayerPuppet)
protected cb func OnAction(action: ListenerAction, consumer: ListenerActionConsumer) -> Bool {
  let system = NaturalFirstPersonSystem.Lookup(this.GetGame());
  if IsDefined(system) {
    system.OnCameraAction(this, action, consumer);
  }
  return wrappedMethod(action, consumer);
}
