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

  private static func Tolerance() -> Float = 0.0001;

  public func Bind(player: ref<PlayerPuppet>) -> Bool {
    let camera = player.GetFPPCameraComponent();
    this.game = player.GetGame();
    if camera != this.camera {
      this.camera = camera;
      this.owned = false;
      this.applied = false;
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
      this.TakeBase();
      this.owned = true;
      return;
    }
    if this.applied && !this.Holds() {
      this.TakeBase();
      this.rebaseCount += 1;
    }
  }

  public func Release() -> Void {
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
    let current = this.camera.GetLocalOrientation();
    let target = this.appliedOrientation;
    let tolerance = NaturalCameraMount.Tolerance();
    let alignment = AbsF(current.i * target.i + current.j * target.j + current.k * target.k + current.r * target.r);
    return Vector4.Distance(this.camera.GetLocalPosition(), this.appliedPosition) < tolerance && alignment > 1.0 - tolerance;
  }
}
