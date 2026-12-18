module NaturalFirstPerson

public struct NaturalHeadPose {
  public let side: Float;
  public let forward: Float;
  public let up: Float;
  public let reach: Float;
}

public abstract class NaturalHead {
  public static func Pose(config: ref<NaturalFirstPersonConfig>, gazePitch: Float, gazeTurn: Float, crouchShare: Float, walkShare: Float, runShare: Float) -> NaturalHeadPose {
    let bend = 1.0 + (Cast<Float>(config.headCrouchBendPercent) / 100.0 - 1.0) * crouchShare;
    let down = ClampF(-gazePitch / 80.0, 0.0, 1.0);
    let ahead = config.headEyeAhead + (config.headEyeAheadWalking - config.headEyeAhead) * walkShare;
    let above = config.headEyeAbove;
    let nod = Deg2Rad(MinF(gazePitch, 0.0) * Cast<Float>(config.headNodPercent) / 100.0);
    let noddedAhead = ahead * CosF(nod) - above * SinF(nod);
    let noddedAbove = ahead * SinF(nod) + above * CosF(nod);
    let standingTuck = config.headChinTuck + (config.headChinTuckRunning - config.headChinTuck) * runShare;
    let crouchingTuck = config.headChinTuckCrouching + (config.headChinTuckCrouchWalking - config.headChinTuckCrouching) * walkShare;
    let chinTuck = standingTuck + (crouchingTuck - standingTuck) * crouchShare;
    let forwardShift = (noddedAhead - ahead - chinTuck * NaturalMath.SmoothRamp(down)) * bend;

    let turned = Quaternion.Transform(NaturalMath.AxisAngle(0.0, 0.0, 1.0, gazeTurn), new Vector4(0.0, ahead + forwardShift, 0.0, 0.0));
    let pose: NaturalHeadPose;
    pose.side = turned.X;
    pose.forward = turned.Y - ahead;
    pose.up = (noddedAbove - above) * bend;
    pose.reach = config.headLookReach * NaturalMath.SmoothRamp((down - 0.5) / 0.5) * bend;
    return pose;
  }
}
