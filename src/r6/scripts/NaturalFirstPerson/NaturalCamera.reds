module NaturalFirstPerson

public class NaturalCamera {
  private let mount: ref<NaturalCameraMount>;
  private let body: ref<NaturalBodyView>;
  private let freeLook: ref<NaturalFreeLook>;
  private let engineEye: ref<NaturalEngineEye>;
  private let head: ref<NaturalHead>;
  private let landing: ref<NaturalBodyReturn>;
  private let vehicleExit: ref<NaturalBodyReturn>;
  private let headEngaged: Bool;
  private let speed: Float;
  private let walkShare: Float;
  private let runShare: Float;
  private let crouchProgress: Float;
  private let weaponProgress: Float;
  private let lastPlayerPosition: Vector4;
  private let hasPlayerPosition: Bool;

  private static func FullWalkSpeed() -> Float = 1.0;
  private static func RunStartSpeed() -> Float = 2.0;
  private static func FullRunSpeed() -> Float = 4.0;
  private static func SpeedSmoothing() -> Float = 0.15;
  private static func CrouchFadeTime() -> Float = 0.4;
  private static func EngageMargin() -> Float = 0.5;
  private static func StartBlendAngle() -> Float = 10.0;
  private static func MinimumStartAngle() -> Float = 10.0;
  private static func MaximumStartAngle() -> Float = 50.0;

  private static func StartAngle(config: ref<NaturalFirstPersonConfig>) -> Float {
    return ClampF(config.bodyViewStartAngle, NaturalCamera.MinimumStartAngle(), NaturalCamera.MaximumStartAngle());
  }

  public static func Create() -> ref<NaturalCamera> {
    let camera = new NaturalCamera();
    camera.mount = new NaturalCameraMount();
    camera.body = new NaturalBodyView();
    camera.freeLook = new NaturalFreeLook();
    camera.engineEye = NaturalEngineEye.Create();
    camera.head = new NaturalHead();
    camera.landing = new NaturalBodyReturn();
    camera.vehicleExit = new NaturalBodyReturn();
    camera.body.Reset();
    camera.freeLook.Reset();
    return camera;
  }

  public func IsFreeLookPending() -> Bool {
    return this.freeLook.IsPending();
  }

  public func IsFreeLookEngaged() -> Bool {
    return this.freeLook.IsEngaged();
  }

  public func IsFreeLookActive() -> Bool {
    return this.freeLook.IsActive();
  }

  public func IsOwned() -> Bool {
    return this.mount.IsOwned();
  }

  public func UndoCount() -> Int32 {
    return this.mount.UndoCount();
  }

  public func EnginePitch() -> Float {
    return this.mount.IsBound() ? this.mount.EnginePitch() : 0.0;
  }

  public func RequestFreeLook() -> Void {
    this.freeLook.SetPending(true);
  }

  public func StopFreeLook(immediate: Bool, returnTime: Float) -> Void {
    this.freeLook.Stop(immediate, returnTime);
  }

  public func Pause() -> Void {
    this.freeLook.Reset();
  }

  public func Shutdown() -> Void {
    this.mount.Release();
    this.body.Reset();
    this.freeLook.Reset();
    this.headEngaged = false;
  }

  public func Detach() -> Void {
    this.Shutdown();
    this.mount.Unbind();
    this.hasPlayerPosition = false;
    this.speed = 0.0;
    this.landing.Reset();
    this.vehicleExit.Reset();
  }

  public func Update(player: ref<PlayerPuppet>, situation: NaturalSituation, config: ref<NaturalFirstPersonConfig>, input: ref<NaturalInput>, delta: Float) -> Void {
    if !this.mount.Bind(player) {
      this.body.Reset();
      this.freeLook.Reset();
      this.headEngaged = false;
      return;
    }
    if situation.outsideHead || situation.inVehicle {
      this.mount.ForgetOffset();
    } else if config.fixCameraDrift {
      this.mount.UndoRestoredOffset();
    }

    this.TrackShares(player, situation, delta);
    let landingHeld = this.landing.Track(situation.inAir, config.bodyViewLandingDelay, config.bodyViewLandingFade, situation.cameraAvailable, delta);
    let exitHeld = this.vehicleExit.Track(situation.inVehicle, config.bodyViewVehicleExitDelay, config.bodyViewVehicleExitFade, situation.cameraAvailable, delta);
    let bodyHeld = situation.weaponGuard || landingHeld || exitHeld;
    let fadeTime = NaturalBodyView.HolsterFadeTime();
    if landingHeld {
      fadeTime = config.bodyViewLandingFade;
    } else if exitHeld {
      fadeTime = config.bodyViewVehicleExitFade;
    }
    this.body.Update(situation.cameraAvailable, bodyHeld, fadeTime, delta);
    let freeLookAllowed = situation.cameraAvailable && NaturalSituationReader.FreeLookAllowed(situation, config);

    let fadePending = !situation.wielding && this.body.IsFading();
    if fadePending && this.freeLook.IsActive() {
      let resumeFreeLook = this.freeLook.IsEngaged();
      this.StopFreeLook(true, 0.0);
      this.freeLook.SetPending(resumeFreeLook);
    }
    if this.freeLook.IsPending() {
      if !freeLookAllowed {
        this.freeLook.SetPending(false);
      } else if !fadePending {
        this.StartFreeLook(input);
      }
    }
    if this.freeLook.IsActive() && !freeLookAllowed {
      this.StopFreeLook(true, 0.0);
    }

    if this.freeLook.IsActive() {
      this.mount.Acquire();
      if this.freeLook.IsEngaged() {
        this.freeLook.ApplyInput(input, delta, this.mount.Zoom(), config, situation.wielding);
      } else {
        this.freeLook.StepReturn(delta);
      }
      this.Compose(situation, config, this.freeLook.AnchorPitch(), 1.0);
      return;
    }

    if !situation.cameraAvailable {
      this.Shutdown();
      return;
    }

    if bodyHeld {
      this.Release();
      return;
    }

    let enginePitch = this.mount.EnginePitch();
    let startAngle = NaturalCamera.StartAngle(config);
    this.headEngaged = this.headEngaged ? enginePitch < -startAngle + NaturalCamera.EngageMargin() : enginePitch < -startAngle;
    if !this.headEngaged {
      this.Release();
      return;
    }

    let angleWeight = NaturalMath.SmoothRamp((-enginePitch - startAngle) / NaturalCamera.StartBlendAngle());
    this.mount.Acquire();
    this.Compose(situation, config, enginePitch, angleWeight);
  }

  public func AddCameraRow(rows: ref<NaturalDebugRows>, situation: NaturalSituation) -> Void {
    if !this.mount.IsBound() {
      rows.Add("Camera", "not found");
    } else if !situation.cameraAvailable {
      rows.Add("Camera", "handed back, " + NaturalSituationReader.HandOverText(situation.handOver));
    } else {
      rows.Add("Camera", this.mount.IsOwned() ? "owned" : "left to the game");
    }
  }

  public func AddStatus(rows: ref<NaturalDebugRows>, showFreeLook: Bool, freeLookInputs: Int32) -> Void {
    rows.Add("Movement", FloatToStringPrec(this.speed, 2) + " m/s, running " + IntToString(RoundF(this.runShare * 100.0)) + "%");
    if this.mount.IsBound() {
      let pitch = this.mount.EnginePitch();
      let fov = this.mount.Fov();
      rows.Add("View", "pitch " + NaturalDebugRows.Angle(pitch) + ", FOV " + NaturalDebugRows.Angle(fov));
      let body: array<String>;
      ArrayPush(body, this.headEngaged ? "head engaged" : "head idle");
      ArrayPush(body, "weight " + FloatToStringPrec(this.body.Weight(), 2));
      if this.landing.IsWaiting() {
        ArrayPush(body, "landing");
      } else if this.vehicleExit.IsWaiting() {
        ArrayPush(body, "vehicle exit");
      } else if this.body.IsFading() {
        ArrayPush(body, "fading");
      }
      rows.List("Body view", body);
      let eye = this.engineEye.Offset(pitch, fov);
      rows.Add("Engine eye", FloatToStringPrec(eye.forward * 100.0, 1) + " cm ahead, " + FloatToStringPrec(eye.vertical * 100.0, 1) + " cm up");
    }
    if showFreeLook {
      rows.Add("Free look", this.freeLook.StateName() + ", turn " + NaturalDebugRows.Angle(this.freeLook.Turn()) + ", pitch " + NaturalDebugRows.Angle(this.freeLook.Pitch()) + ", " + IntToString(freeLookInputs) + " inputs");
    }
  }

  private func TrackShares(player: ref<PlayerPuppet>, situation: NaturalSituation, delta: Float) -> Void {
    let position = player.GetWorldPosition();
    if this.hasPlayerPosition && delta > 0.0 {
      let moveX = position.X - this.lastPlayerPosition.X;
      let moveY = position.Y - this.lastPlayerPosition.Y;
      let current = SqrtF(moveX * moveX + moveY * moveY) / delta;
      this.speed += (current - this.speed) * (1.0 - ExpF(-delta / NaturalCamera.SpeedSmoothing()));
    }
    this.lastPlayerPosition = position;
    this.hasPlayerPosition = true;

    this.walkShare = NaturalMath.SmoothRamp(this.speed / NaturalCamera.FullWalkSpeed());
    this.runShare = NaturalMath.SmoothRamp((this.speed - NaturalCamera.RunStartSpeed()) / (NaturalCamera.FullRunSpeed() - NaturalCamera.RunStartSpeed()));
    let crouchStep = delta / NaturalCamera.CrouchFadeTime();
    this.crouchProgress = situation.crouched ? MinF(1.0, this.crouchProgress + crouchStep) : MaxF(0.0, this.crouchProgress - crouchStep);
    let weaponStep = delta / NaturalBodyView.HolsterFadeTime();
    this.weaponProgress = situation.wielding ? MinF(1.0, this.weaponProgress + weaponStep) : MaxF(0.0, this.weaponProgress - weaponStep);
  }

  private func StartFreeLook(input: ref<NaturalInput>) -> Void {
    this.mount.Acquire();
    this.freeLook.Start(this.mount.EnginePitch());
    input.Clear();
  }

  private func Release() -> Void {
    this.mount.Release();
    this.headEngaged = false;
  }

  private func Compose(situation: NaturalSituation, config: ref<NaturalFirstPersonConfig>, enginePitch: Float, angleWeight: Float) -> Void {
    let freeLooking = this.freeLook.IsActive();
    let gazePitch = freeLooking ? this.freeLook.Pitch() : enginePitch;
    let gazeTurn = freeLooking ? this.freeLook.Turn() : 0.0;
    let weight = this.body.Weight() * angleWeight;
    let verticalFov = this.mount.Fov();
    let engineEye = this.engineEye.Offset(enginePitch, verticalFov);

    let eye = engineEye;
    let sideShift = 0.0;
    let reach = 0.0;
    if !freeLooking || !situation.weaponGuard {
      let gazeEngineEye = freeLooking ? this.engineEye.Offset(gazePitch, verticalFov) : engineEye;
      let shares = NaturalHeadShares(NaturalMath.SmoothRamp(this.crouchProgress), this.walkShare, this.runShare, NaturalMath.SmoothRamp(this.weaponProgress));
      let head = this.head.Pose(config, gazePitch, gazeTurn, shares);
      eye = NaturalMath.Lerp(gazeEngineEye, NaturalPlaneOffset(head.forward, head.up), weight);
      sideShift = head.side * weight;
      reach = head.reach * weight;
    }
    let eyeShift = NaturalMath.RotatePitch(-enginePitch, NaturalMath.Subtract(eye, engineEye));

    let base = this.mount.BasePosition();
    let position = new Vector4(base.X + sideShift, base.Y + eyeShift.forward, base.Z + eyeShift.vertical, base.W);
    let orientation = NaturalMath.AxisAngle(1.0, 0.0, 0.0, -enginePitch)
      * NaturalMath.AxisAngle(0.0, 0.0, 1.0, gazeTurn)
      * NaturalMath.AxisAngle(1.0, 0.0, 0.0, gazePitch - reach)
      * this.mount.BaseOrientation();

    this.mount.Apply(position, orientation);
  }
}
