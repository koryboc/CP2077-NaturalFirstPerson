module NaturalFirstPerson

public struct NaturalHeadPose {
  public let side: Float;
  public let forward: Float;
  public let up: Float;
  public let reach: Float;
}

public struct NaturalHeadShares {
  public let crouch: Float;
  public let walk: Float;
  public let run: Float;
  public let weapon: Float;
}

public class NaturalHead {
  private let config: wref<NaturalFirstPersonConfig>;
  private let nodShare: Float;
  private let weaponNodShare: Float;
  private let crouchBendExtra: Float;

  private static func HeightRampShare() -> Float = 0.25;

  public func Pose(config: ref<NaturalFirstPersonConfig>, gazePitch: Float, gazeTurn: Float, shares: NaturalHeadShares) -> NaturalHeadPose {
    if this.config != config {
      this.config = config;
      this.nodShare = Cast<Float>(config.headNodPercent) / 100.0;
      this.weaponNodShare = Cast<Float>(config.weaponNodPercent) / 100.0;
      this.crouchBendExtra = Cast<Float>(config.headCrouchBendPercent) / 100.0 - 1.0;
    }
    let unarmedAbove = config.headEyeAbove + (config.headEyeAboveWalking - config.headEyeAbove) * shares.walk;
    let above = NaturalHead.Blend(unarmedAbove, config.weaponEyeAbove, shares.weapon);
    let height = NaturalHead.Blend(config.headHeight, config.weaponHeadHeight, shares.weapon);
    let crouchTuck = NaturalHead.Blend(config.headChinTuckCrouching, config.weaponChinTuckCrouching, shares.weapon);
    let crouchWalkTuck = NaturalHead.Blend(config.headChinTuckCrouchWalking, config.weaponChinTuckCrouchWalking, shares.weapon);
    let lookReach = NaturalHead.Blend(config.headLookReach, config.weaponLookReach, shares.weapon);

    let bend = 1.0 + this.crouchBendExtra * shares.crouch;
    let down = ClampF(-gazePitch / NaturalMath.PitchLimit(), 0.0, 1.0);
    let ahead = config.headEyeAhead + (config.headEyeAheadWalking - config.headEyeAhead) * shares.walk;
    let nod = Deg2Rad(MinF(gazePitch, 0.0) * NaturalHead.Blend(this.nodShare, this.weaponNodShare, shares.weapon));
    let nodCos = CosF(nod);
    let nodSin = SinF(nod);
    let noddedAhead = ahead * nodCos - above * nodSin;
    let noddedAbove = ahead * nodSin + above * nodCos;
    let standingTuck = config.headChinTuck + (config.headChinTuckRunning - config.headChinTuck) * shares.run;
    let crouchingTuck = crouchTuck + (crouchWalkTuck - crouchTuck) * shares.walk;
    let chinTuck = standingTuck + (crouchingTuck - standingTuck) * shares.crouch;
    let forwardShift = (noddedAhead - ahead - chinTuck * NaturalMath.SmoothRamp(down)) * bend;

    let turned = Quaternion.Transform(NaturalMath.AxisAngle(0.0, 0.0, 1.0, gazeTurn), new Vector4(0.0, ahead + forwardShift, 0.0, 0.0));
    let pose: NaturalHeadPose;
    pose.side = turned.X;
    pose.forward = turned.Y - ahead;
    pose.up = (noddedAbove - above) * bend + height * NaturalMath.SmoothRamp(down / NaturalHead.HeightRampShare());
    pose.reach = lookReach * NaturalMath.SmoothRamp((down - 0.5) / 0.5) * bend;
    return pose;
  }

  private static func Blend(normal: Float, armed: Float, weapon: Float) -> Float {
    return normal + (armed - normal) * weapon;
  }
}
