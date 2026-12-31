module NaturalFirstPerson

public class NaturalInput {
  private let mouseDX: Float;
  private let mouseDY: Float;
  private let stickX: Float;
  private let stickY: Float;
  private let mouseInvertX: Bool;
  private let mouseInvertY: Bool;
  private let stickInvertX: Bool;
  private let stickInvertY: Bool;

  public static func FreeLookActions() -> array<CName> {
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

  public func ReadInvert(game: GameInstance) -> Void {
    let settings = GameInstance.GetSettingsSystem(game);
    this.mouseInvertX = this.ReadInvertSetting(settings, n"/controls/fppcameramouse", n"FPP_MouseInvertX");
    this.mouseInvertY = this.ReadInvertSetting(settings, n"/controls/fppcameramouse", n"FPP_MouseInvertY");
    this.stickInvertX = this.ReadInvertSetting(settings, n"/controls/fppcamerapad", n"FPP_PadInvertX");
    this.stickInvertY = this.ReadInvertSetting(settings, n"/controls/fppcamerapad", n"FPP_PadInvertY");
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
    return this.mouseInvertX ? -this.mouseDX : this.mouseDX;
  }

  public func MousePitch() -> Float {
    return this.mouseInvertY ? -this.mouseDY : this.mouseDY;
  }

  public func StickTurn() -> Float {
    return this.stickInvertX ? -this.stickX : this.stickX;
  }

  public func StickPitch() -> Float {
    return this.stickInvertY ? -this.stickY : this.stickY;
  }

  private func ReadInvertSetting(settings: ref<UserSettings>, group: CName, name: CName) -> Bool {
    let setting = settings.GetVar(group, name) as ConfigVarBool;
    return IsDefined(setting) && setting.GetValue();
  }
}

@addField(PlayerPuppet)
public let naturalFirstPersonSystem: wref<NaturalFirstPersonSystem>;

@wrapMethod(PlayerPuppet)
protected cb func OnAction(action: ListenerAction, consumer: ListenerActionConsumer) -> Bool {
  let system = this.naturalFirstPersonSystem;
  if IsDefined(system) {
    system.OnFreeLookAction(this, action, consumer);
  }
  return wrappedMethod(action, consumer);
}
