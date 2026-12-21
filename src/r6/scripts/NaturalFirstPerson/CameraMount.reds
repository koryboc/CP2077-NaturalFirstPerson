module NaturalFirstPerson

public class NaturalCameraMount {
  private let camera: wref<FPPCameraComponent>;
  private let game: GameInstance;
  private let owned: Bool;
  private let basePosition: Vector4;
  private let baseOrientation: Quaternion;
  private let applied: Bool;
  private let appliedPosition: Vector4;
  private let appliedOrientation: Quaternion;
  private let rebaseCount: Int32;
  private let strayed: Bool;
  private let strayPosition: Vector4;
  private let strayOrientation: Quaternion;
  private let cleanPosition: Vector4;
  private let cleanOrientation: Quaternion;
  private let restoreCount: Int32;

  private static func Tolerance() -> Float = 0.0001;
  private static func StrayDistance() -> Float = 0.02;
  private static func StrayAlignment() -> Float = 0.9998;

  public func Bind(player: ref<PlayerPuppet>) -> Bool {
    let camera = player.GetFPPCameraComponent();
    this.game = player.GetGame();
    if camera != this.camera {
      this.camera = camera;
      this.owned = false;
      this.applied = false;
      this.strayed = false;
    }
    return IsDefined(this.camera);
  }

  public func Unbind() -> Void {
    this.Release();
    this.camera = null;
  }

  public func IsBound() -> Bool {
    return IsDefined(this.camera);
  }

  public func IsOwned() -> Bool {
    return this.owned;
  }

  public func RebaseCount() -> Int32 {
    return this.rebaseCount;
  }

  public func RestoreCount() -> Int32 {
    return this.restoreCount;
  }

  public func Guard() -> Void {
    if this.strayed && this.Near(this.strayPosition, this.strayOrientation) {
      this.RestoreClean();
    }
  }

  public func Fov() -> Float {
    return this.camera.GetFOV();
  }

  public func Zoom() -> Float {
    let zoom = this.camera.GetZoom();
    return zoom > 0.05 ? zoom : 1.0;
  }

  public func EnginePitch() -> Float {
    let world = GameInstance.GetCameraSystem(this.game).GetActiveCameraForward();
    let local = Quaternion.GetForward(this.camera.GetLocalOrientation());
    let radius = SqrtF(local.Y * local.Y + local.Z * local.Z);
    if radius < 0.001 {
      return 0.0;
    }
    return Rad2Deg(AsinF(ClampF(world.Z / radius, -1.0, 1.0)) - AtanF(local.Z, local.Y));
  }

  public func BasePosition() -> Vector4 {
    return this.basePosition;
  }

  public func BaseOrientation() -> Quaternion {
    return this.baseOrientation;
  }

  public func Acquire() -> Void {
    if !this.owned {
      if this.strayed {
        this.RestoreClean();
      } else {
        this.TakeBase();
      }
      this.owned = true;
      return;
    }
    if this.applied && !this.Holds(this.appliedPosition, this.appliedOrientation) {
      if !this.strayed {
        this.strayed = true;
        this.strayPosition = this.appliedPosition;
        this.strayOrientation = this.appliedOrientation;
        this.cleanPosition = this.basePosition;
        this.cleanOrientation = this.baseOrientation;
      }
      this.TakeBase();
      this.rebaseCount += 1;
    }
  }

  public func Release() -> Void {
    if this.owned && IsDefined(this.camera) && (!this.applied || this.Holds(this.appliedPosition, this.appliedOrientation)) {
      this.camera.SetLocalTransform(this.basePosition, this.baseOrientation);
    }
    this.owned = false;
    this.applied = false;
  }

  public func Apply(position: Vector4, orientation: Quaternion) -> Void {
    this.camera.SetLocalTransform(position, orientation);
    this.appliedPosition = position;
    this.appliedOrientation = orientation;
    this.applied = true;
  }

  private func TakeBase() -> Void {
    this.basePosition = this.camera.GetLocalPosition();
    this.baseOrientation = this.camera.GetLocalOrientation();
    this.applied = false;
  }

  private func RestoreClean() -> Void {
    this.camera.SetLocalTransform(this.cleanPosition, this.cleanOrientation);
    this.basePosition = this.cleanPosition;
    this.baseOrientation = this.cleanOrientation;
    this.applied = false;
    this.strayed = false;
    this.restoreCount += 1;
  }

  private func Holds(position: Vector4, orientation: Quaternion) -> Bool {
    let tolerance = NaturalCameraMount.Tolerance();
    return this.Matches(position, orientation, tolerance, 1.0 - tolerance);
  }

  private func Near(position: Vector4, orientation: Quaternion) -> Bool {
    return this.Matches(position, orientation, NaturalCameraMount.StrayDistance(), NaturalCameraMount.StrayAlignment());
  }

  private func Matches(position: Vector4, orientation: Quaternion, distance: Float, alignment: Float) -> Bool {
    let current = this.camera.GetLocalOrientation();
    let dot = AbsF(current.i * orientation.i + current.j * orientation.j + current.k * orientation.k + current.r * orientation.r);
    return Vector4.Distance(this.camera.GetLocalPosition(), position) < distance && dot > alignment;
  }
}
