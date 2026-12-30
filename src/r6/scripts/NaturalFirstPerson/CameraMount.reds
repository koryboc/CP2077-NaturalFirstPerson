module NaturalFirstPerson

public class NaturalCameraMount {
  private let player: wref<PlayerPuppet>;
  private let camera: wref<FPPCameraComponent>;
  private let cameraSystem: ref<CameraSystem>;
  private let owned: Bool;
  private let basePosition: Vector4;
  private let baseOrientation: Quaternion;
  private let applied: Bool;
  private let appliedPosition: Vector4;
  private let appliedOrientation: Quaternion;
  private let offsetLeft: Bool;
  private let offsetPosition: Vector4;
  private let offsetOrientation: Quaternion;
  private let cleanPosition: Vector4;
  private let cleanOrientation: Quaternion;
  private let undoCount: Int32;

  private static func Tolerance() -> Float = 0.0001;
  private static func RestoreDistance() -> Float = 0.02;
  private static func RestoreAlignment() -> Float = 0.99985;
  private static func MinimumOffset() -> Float = 0.002;

  public func Bind(player: ref<PlayerPuppet>) -> Bool {
    if player == this.player && IsDefined(this.camera) {
      return true;
    }
    this.player = player;
    this.camera = player.GetFPPCameraComponent();
    this.cameraSystem = GameInstance.GetCameraSystem(player.GetGame());
    this.owned = false;
    this.applied = false;
    this.offsetLeft = false;
    return IsDefined(this.camera);
  }

  public func Unbind() -> Void {
    this.Release();
    this.camera = null;
    this.player = null;
  }

  public func IsBound() -> Bool {
    return IsDefined(this.camera);
  }

  public func IsOwned() -> Bool {
    return this.owned;
  }

  public func Fov() -> Float {
    return this.camera.GetFOV();
  }

  public func Zoom() -> Float {
    let zoom = this.camera.GetZoom();
    return zoom > 0.05 ? zoom : 1.0;
  }

  public func EnginePitch() -> Float {
    let world = this.cameraSystem.GetActiveCameraForward();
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

  public func UndoCount() -> Int32 {
    return this.undoCount;
  }

  public func ForgetOffset() -> Void {
    this.offsetLeft = false;
  }

  public func UndoRestoredOffset() -> Void {
    if !this.offsetLeft || (this.owned && this.applied && this.Holds()) {
      return;
    }
    if !this.Near(this.offsetPosition, this.offsetOrientation) {
      return;
    }
    this.camera.SetLocalTransform(this.cleanPosition, this.cleanOrientation);
    this.offsetLeft = false;
    this.undoCount += 1;
    if this.owned {
      this.basePosition = this.cleanPosition;
      this.baseOrientation = this.cleanOrientation;
      this.applied = false;
    }
  }

  public func Acquire() -> Void {
    if !this.owned {
      this.TakeBase();
      this.owned = true;
      return;
    }
    if this.applied && !this.Holds() {
      this.TakeBase();
    }
  }

  public func Release() -> Void {
    if this.owned && this.applied && Vector4.Distance(this.appliedPosition, this.basePosition) > NaturalCameraMount.MinimumOffset() {
      this.offsetLeft = true;
      this.offsetPosition = this.appliedPosition;
      this.offsetOrientation = this.appliedOrientation;
      this.cleanPosition = this.basePosition;
      this.cleanOrientation = this.baseOrientation;
    }
    if this.owned && IsDefined(this.camera) && (!this.applied || this.Holds()) {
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

  private func Holds() -> Bool {
    let tolerance = NaturalCameraMount.Tolerance();
    return this.Matches(this.appliedPosition, this.appliedOrientation, tolerance, 1.0 - tolerance);
  }

  private func Near(position: Vector4, orientation: Quaternion) -> Bool {
    return this.Matches(position, orientation, NaturalCameraMount.RestoreDistance(), NaturalCameraMount.RestoreAlignment());
  }

  private func Matches(position: Vector4, orientation: Quaternion, distance: Float, alignment: Float) -> Bool {
    let current = this.camera.GetLocalOrientation();
    let dot = AbsF(current.i * orientation.i + current.j * orientation.j + current.k * orientation.k + current.r * orientation.r);
    return Vector4.Distance(this.camera.GetLocalPosition(), position) < distance && dot > alignment;
  }
}
