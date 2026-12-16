module NaturalFirstPerson

public class NaturalCameraMount {
  private let camera: wref<FPPCameraComponent>;
  private let game: GameInstance;
  private let owned: Bool;
  private let basePosition: Vector4;
  private let baseOrientation: Quaternion;

  public func Bind(player: ref<PlayerPuppet>) -> Bool {
    let camera = player.GetFPPCameraComponent();
    this.game = player.GetGame();
    if camera != this.camera {
      this.camera = camera;
      this.owned = false;
    }
    return IsDefined(this.camera);
  }

  public func Unbind() -> Void {
    this.Release();
    this.camera = null;
  }

  public func IsOwned() -> Bool {
    return this.owned;
  }

  public func IsBound() -> Bool {
    return IsDefined(this.camera);
  }

  public func Zoom() -> Float {
    let zoom = this.camera.GetZoom();
    return zoom > 0.05 ? zoom : 1.0;
  }

  public func BasePosition() -> Vector4 {
    return this.basePosition;
  }

  public func BaseOrientation() -> Quaternion {
    return this.baseOrientation;
  }

  public func Fov() -> Float {
    return this.camera.GetFOV();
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

  public func Acquire() -> Void {
    if this.owned {
      return;
    }
    this.basePosition = this.camera.GetLocalPosition();
    this.baseOrientation = this.camera.GetLocalOrientation();
    this.owned = true;
  }

  public func Release() -> Void {
    if this.owned && IsDefined(this.camera) {
      this.camera.SetLocalTransform(this.basePosition, this.baseOrientation);
    }
    this.owned = false;
  }

  public func Apply(position: Vector4, orientation: Quaternion) -> Void {
    this.camera.SetLocalTransform(position, orientation);
  }
}
