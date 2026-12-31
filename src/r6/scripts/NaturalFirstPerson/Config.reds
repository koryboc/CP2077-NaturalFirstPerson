module NaturalFirstPerson

public class NaturalFirstPersonConfig {
  @runtimeProperty("ModSettings.mod", "NaturalFirstPerson-Mod")
  @runtimeProperty("ModSettings.category", "NaturalFirstPerson-Category-General")
  @runtimeProperty("ModSettings.category.order", "0")
  @runtimeProperty("ModSettings.displayName", "NaturalFirstPerson-Setting-enabled")
  @runtimeProperty("ModSettings.description", "NaturalFirstPerson-Setting-enabled-Description")
  public let enabled: Bool = true;

  @runtimeProperty("ModSettings.mod", "NaturalFirstPerson-Mod")
  @runtimeProperty("ModSettings.category", "NaturalFirstPerson-Category-General")
  @runtimeProperty("ModSettings.category.order", "0")
  @runtimeProperty("ModSettings.displayName", "NaturalFirstPerson-Setting-naturalFirstPersonToggle")
  @runtimeProperty("ModSettings.description", "NaturalFirstPerson-Setting-naturalFirstPersonToggle-Description")
  public let naturalFirstPersonToggle: EInputKey = EInputKey.IK_Delete;

  @runtimeProperty("ModSettings.mod", "NaturalFirstPerson-Mod")
  @runtimeProperty("ModSettings.category", "NaturalFirstPerson-Category-General")
  @runtimeProperty("ModSettings.category.order", "0")
  @runtimeProperty("ModSettings.displayName", "NaturalFirstPerson-Setting-fixCameraDrift")
  @runtimeProperty("ModSettings.description", "NaturalFirstPerson-Setting-fixCameraDrift-Description")
  public let fixCameraDrift: Bool = false;

  @runtimeProperty("ModSettings.mod", "NaturalFirstPerson-Mod")
  @runtimeProperty("ModSettings.category", "NaturalFirstPerson-Category-HeadModel")
  @runtimeProperty("ModSettings.category.order", "1")
  @runtimeProperty("ModSettings.displayName", "NaturalFirstPerson-Setting-headEyeAhead")
  @runtimeProperty("ModSettings.description", "NaturalFirstPerson-Setting-headEyeAhead-Description")
  @runtimeProperty("ModSettings.min", "0.0")
  @runtimeProperty("ModSettings.max", "0.20")
  @runtimeProperty("ModSettings.step", "0.005")
  public let headEyeAhead: Float = 0.05;

  @runtimeProperty("ModSettings.mod", "NaturalFirstPerson-Mod")
  @runtimeProperty("ModSettings.category", "NaturalFirstPerson-Category-HeadModel")
  @runtimeProperty("ModSettings.category.order", "1")
  @runtimeProperty("ModSettings.displayName", "NaturalFirstPerson-Setting-headEyeAheadWalking")
  @runtimeProperty("ModSettings.description", "NaturalFirstPerson-Setting-headEyeAheadWalking-Description")
  @runtimeProperty("ModSettings.min", "0.0")
  @runtimeProperty("ModSettings.max", "0.20")
  @runtimeProperty("ModSettings.step", "0.005")
  public let headEyeAheadWalking: Float = 0.15;

  @runtimeProperty("ModSettings.mod", "NaturalFirstPerson-Mod")
  @runtimeProperty("ModSettings.category", "NaturalFirstPerson-Category-HeadModel")
  @runtimeProperty("ModSettings.category.order", "1")
  @runtimeProperty("ModSettings.displayName", "NaturalFirstPerson-Setting-headEyeAbove")
  @runtimeProperty("ModSettings.description", "NaturalFirstPerson-Setting-headEyeAbove-Description")
  @runtimeProperty("ModSettings.min", "-0.10")
  @runtimeProperty("ModSettings.max", "0.20")
  @runtimeProperty("ModSettings.step", "0.005")
  public let headEyeAbove: Float = 0.07;

  @runtimeProperty("ModSettings.mod", "NaturalFirstPerson-Mod")
  @runtimeProperty("ModSettings.category", "NaturalFirstPerson-Category-HeadModel")
  @runtimeProperty("ModSettings.category.order", "1")
  @runtimeProperty("ModSettings.displayName", "NaturalFirstPerson-Setting-headEyeAboveWalking")
  @runtimeProperty("ModSettings.description", "NaturalFirstPerson-Setting-headEyeAboveWalking-Description")
  @runtimeProperty("ModSettings.min", "-0.10")
  @runtimeProperty("ModSettings.max", "0.20")
  @runtimeProperty("ModSettings.step", "0.005")
  public let headEyeAboveWalking: Float = 0.15;

  @runtimeProperty("ModSettings.mod", "NaturalFirstPerson-Mod")
  @runtimeProperty("ModSettings.category", "NaturalFirstPerson-Category-HeadModel")
  @runtimeProperty("ModSettings.category.order", "1")
  @runtimeProperty("ModSettings.displayName", "NaturalFirstPerson-Setting-headHeight")
  @runtimeProperty("ModSettings.description", "NaturalFirstPerson-Setting-headHeight-Description")
  @runtimeProperty("ModSettings.min", "-0.10")
  @runtimeProperty("ModSettings.max", "0.10")
  @runtimeProperty("ModSettings.step", "0.005")
  public let headHeight: Float = 0.0;

  @runtimeProperty("ModSettings.mod", "NaturalFirstPerson-Mod")
  @runtimeProperty("ModSettings.category", "NaturalFirstPerson-Category-HeadModel")
  @runtimeProperty("ModSettings.category.order", "1")
  @runtimeProperty("ModSettings.displayName", "NaturalFirstPerson-Setting-headNodPercent")
  @runtimeProperty("ModSettings.description", "NaturalFirstPerson-Setting-headNodPercent-Description")
  @runtimeProperty("ModSettings.min", "0")
  @runtimeProperty("ModSettings.max", "100")
  @runtimeProperty("ModSettings.step", "5")
  public let headNodPercent: Int32 = 40;

  @runtimeProperty("ModSettings.mod", "NaturalFirstPerson-Mod")
  @runtimeProperty("ModSettings.category", "NaturalFirstPerson-Category-HeadModel")
  @runtimeProperty("ModSettings.category.order", "1")
  @runtimeProperty("ModSettings.displayName", "NaturalFirstPerson-Setting-headChinTuck")
  @runtimeProperty("ModSettings.description", "NaturalFirstPerson-Setting-headChinTuck-Description")
  @runtimeProperty("ModSettings.min", "0.0")
  @runtimeProperty("ModSettings.max", "0.25")
  @runtimeProperty("ModSettings.step", "0.005")
  public let headChinTuck: Float = 0.02;

  @runtimeProperty("ModSettings.mod", "NaturalFirstPerson-Mod")
  @runtimeProperty("ModSettings.category", "NaturalFirstPerson-Category-HeadModel")
  @runtimeProperty("ModSettings.category.order", "1")
  @runtimeProperty("ModSettings.displayName", "NaturalFirstPerson-Setting-headChinTuckCrouching")
  @runtimeProperty("ModSettings.description", "NaturalFirstPerson-Setting-headChinTuckCrouching-Description")
  @runtimeProperty("ModSettings.min", "0.0")
  @runtimeProperty("ModSettings.max", "0.25")
  @runtimeProperty("ModSettings.step", "0.005")
  public let headChinTuckCrouching: Float = 0.18;

  @runtimeProperty("ModSettings.mod", "NaturalFirstPerson-Mod")
  @runtimeProperty("ModSettings.category", "NaturalFirstPerson-Category-HeadModel")
  @runtimeProperty("ModSettings.category.order", "1")
  @runtimeProperty("ModSettings.displayName", "NaturalFirstPerson-Setting-headChinTuckCrouchWalking")
  @runtimeProperty("ModSettings.description", "NaturalFirstPerson-Setting-headChinTuckCrouchWalking-Description")
  @runtimeProperty("ModSettings.min", "0.0")
  @runtimeProperty("ModSettings.max", "0.25")
  @runtimeProperty("ModSettings.step", "0.005")
  public let headChinTuckCrouchWalking: Float = 0.15;

  @runtimeProperty("ModSettings.mod", "NaturalFirstPerson-Mod")
  @runtimeProperty("ModSettings.category", "NaturalFirstPerson-Category-HeadModel")
  @runtimeProperty("ModSettings.category.order", "1")
  @runtimeProperty("ModSettings.displayName", "NaturalFirstPerson-Setting-headChinTuckRunning")
  @runtimeProperty("ModSettings.description", "NaturalFirstPerson-Setting-headChinTuckRunning-Description")
  @runtimeProperty("ModSettings.min", "0.0")
  @runtimeProperty("ModSettings.max", "0.25")
  @runtimeProperty("ModSettings.step", "0.005")
  public let headChinTuckRunning: Float = 0.0;

  @runtimeProperty("ModSettings.mod", "NaturalFirstPerson-Mod")
  @runtimeProperty("ModSettings.category", "NaturalFirstPerson-Category-HeadModel")
  @runtimeProperty("ModSettings.category.order", "1")
  @runtimeProperty("ModSettings.displayName", "NaturalFirstPerson-Setting-headLookReach")
  @runtimeProperty("ModSettings.description", "NaturalFirstPerson-Setting-headLookReach-Description")
  @runtimeProperty("ModSettings.min", "0.0")
  @runtimeProperty("ModSettings.max", "16.0")
  @runtimeProperty("ModSettings.step", "0.5")
  public let headLookReach: Float = 8.0;

  @runtimeProperty("ModSettings.mod", "NaturalFirstPerson-Mod")
  @runtimeProperty("ModSettings.category", "NaturalFirstPerson-Category-HeadModel")
  @runtimeProperty("ModSettings.category.order", "1")
  @runtimeProperty("ModSettings.displayName", "NaturalFirstPerson-Setting-headCrouchBendPercent")
  @runtimeProperty("ModSettings.description", "NaturalFirstPerson-Setting-headCrouchBendPercent-Description")
  @runtimeProperty("ModSettings.min", "100")
  @runtimeProperty("ModSettings.max", "200")
  @runtimeProperty("ModSettings.step", "5")
  public let headCrouchBendPercent: Int32 = 125;

  @runtimeProperty("ModSettings.mod", "NaturalFirstPerson-Mod")
  @runtimeProperty("ModSettings.category", "NaturalFirstPerson-Category-HeadModelWithWeapon")
  @runtimeProperty("ModSettings.category.order", "2")
  @runtimeProperty("ModSettings.displayName", "NaturalFirstPerson-Setting-weaponEyeAbove")
  @runtimeProperty("ModSettings.description", "NaturalFirstPerson-Setting-weaponEyeAbove-Description")
  @runtimeProperty("ModSettings.min", "-0.10")
  @runtimeProperty("ModSettings.max", "0.20")
  @runtimeProperty("ModSettings.step", "0.005")
  public let weaponEyeAbove: Float = 0.12;

  @runtimeProperty("ModSettings.mod", "NaturalFirstPerson-Mod")
  @runtimeProperty("ModSettings.category", "NaturalFirstPerson-Category-HeadModelWithWeapon")
  @runtimeProperty("ModSettings.category.order", "2")
  @runtimeProperty("ModSettings.displayName", "NaturalFirstPerson-Setting-weaponHeadHeight")
  @runtimeProperty("ModSettings.description", "NaturalFirstPerson-Setting-weaponHeadHeight-Description")
  @runtimeProperty("ModSettings.min", "-0.10")
  @runtimeProperty("ModSettings.max", "0.10")
  @runtimeProperty("ModSettings.step", "0.005")
  public let weaponHeadHeight: Float = 0.04;

  @runtimeProperty("ModSettings.mod", "NaturalFirstPerson-Mod")
  @runtimeProperty("ModSettings.category", "NaturalFirstPerson-Category-HeadModelWithWeapon")
  @runtimeProperty("ModSettings.category.order", "2")
  @runtimeProperty("ModSettings.displayName", "NaturalFirstPerson-Setting-weaponNodPercent")
  @runtimeProperty("ModSettings.description", "NaturalFirstPerson-Setting-weaponNodPercent-Description")
  @runtimeProperty("ModSettings.min", "0")
  @runtimeProperty("ModSettings.max", "100")
  @runtimeProperty("ModSettings.step", "5")
  public let weaponNodPercent: Int32 = 100;

  @runtimeProperty("ModSettings.mod", "NaturalFirstPerson-Mod")
  @runtimeProperty("ModSettings.category", "NaturalFirstPerson-Category-HeadModelWithWeapon")
  @runtimeProperty("ModSettings.category.order", "2")
  @runtimeProperty("ModSettings.displayName", "NaturalFirstPerson-Setting-weaponChinTuckCrouching")
  @runtimeProperty("ModSettings.description", "NaturalFirstPerson-Setting-weaponChinTuckCrouching-Description")
  @runtimeProperty("ModSettings.min", "0.0")
  @runtimeProperty("ModSettings.max", "0.25")
  @runtimeProperty("ModSettings.step", "0.005")
  public let weaponChinTuckCrouching: Float = 0.05;

  @runtimeProperty("ModSettings.mod", "NaturalFirstPerson-Mod")
  @runtimeProperty("ModSettings.category", "NaturalFirstPerson-Category-HeadModelWithWeapon")
  @runtimeProperty("ModSettings.category.order", "2")
  @runtimeProperty("ModSettings.displayName", "NaturalFirstPerson-Setting-weaponChinTuckCrouchWalking")
  @runtimeProperty("ModSettings.description", "NaturalFirstPerson-Setting-weaponChinTuckCrouchWalking-Description")
  @runtimeProperty("ModSettings.min", "0.0")
  @runtimeProperty("ModSettings.max", "0.25")
  @runtimeProperty("ModSettings.step", "0.005")
  public let weaponChinTuckCrouchWalking: Float = 0.02;

  @runtimeProperty("ModSettings.mod", "NaturalFirstPerson-Mod")
  @runtimeProperty("ModSettings.category", "NaturalFirstPerson-Category-HeadModelWithWeapon")
  @runtimeProperty("ModSettings.category.order", "2")
  @runtimeProperty("ModSettings.displayName", "NaturalFirstPerson-Setting-weaponLookReach")
  @runtimeProperty("ModSettings.description", "NaturalFirstPerson-Setting-weaponLookReach-Description")
  @runtimeProperty("ModSettings.min", "0.0")
  @runtimeProperty("ModSettings.max", "16.0")
  @runtimeProperty("ModSettings.step", "0.5")
  public let weaponLookReach: Float = 12.0;

  @runtimeProperty("ModSettings.mod", "NaturalFirstPerson-Mod")
  @runtimeProperty("ModSettings.category", "NaturalFirstPerson-Category-BodyView")
  @runtimeProperty("ModSettings.category.order", "3")
  @runtimeProperty("ModSettings.displayName", "NaturalFirstPerson-Setting-bodyViewStartAngle")
  @runtimeProperty("ModSettings.description", "NaturalFirstPerson-Setting-bodyViewStartAngle-Description")
  @runtimeProperty("ModSettings.min", "10.0")
  @runtimeProperty("ModSettings.max", "50.0")
  @runtimeProperty("ModSettings.step", "1.0")
  public let bodyViewStartAngle: Float = 40.0;

  @runtimeProperty("ModSettings.mod", "NaturalFirstPerson-Mod")
  @runtimeProperty("ModSettings.category", "NaturalFirstPerson-Category-BodyView")
  @runtimeProperty("ModSettings.category.order", "3")
  @runtimeProperty("ModSettings.displayName", "NaturalFirstPerson-Setting-bodyViewCrouching")
  @runtimeProperty("ModSettings.description", "NaturalFirstPerson-Setting-bodyViewCrouching-Description")
  public let bodyViewCrouching: Bool = true;

  @runtimeProperty("ModSettings.mod", "NaturalFirstPerson-Mod")
  @runtimeProperty("ModSettings.category", "NaturalFirstPerson-Category-BodyView")
  @runtimeProperty("ModSettings.category.order", "3")
  @runtimeProperty("ModSettings.displayName", "NaturalFirstPerson-Setting-bodyViewSprinting")
  @runtimeProperty("ModSettings.description", "NaturalFirstPerson-Setting-bodyViewSprinting-Description")
  public let bodyViewSprinting: Bool = true;

  @runtimeProperty("ModSettings.mod", "NaturalFirstPerson-Mod")
  @runtimeProperty("ModSettings.category", "NaturalFirstPerson-Category-BodyView")
  @runtimeProperty("ModSettings.category.order", "3")
  @runtimeProperty("ModSettings.displayName", "NaturalFirstPerson-Setting-bodyViewInAir")
  @runtimeProperty("ModSettings.description", "NaturalFirstPerson-Setting-bodyViewInAir-Description")
  public let bodyViewInAir: Bool = false;

  @runtimeProperty("ModSettings.mod", "NaturalFirstPerson-Mod")
  @runtimeProperty("ModSettings.category", "NaturalFirstPerson-Category-BodyView")
  @runtimeProperty("ModSettings.category.order", "3")
  @runtimeProperty("ModSettings.displayName", "NaturalFirstPerson-Setting-bodyViewLandingDelay")
  @runtimeProperty("ModSettings.description", "NaturalFirstPerson-Setting-bodyViewLandingDelay-Description")
  @runtimeProperty("ModSettings.min", "0.0")
  @runtimeProperty("ModSettings.max", "3.0")
  @runtimeProperty("ModSettings.step", "0.1")
  public let bodyViewLandingDelay: Float = 0.3;

  @runtimeProperty("ModSettings.mod", "NaturalFirstPerson-Mod")
  @runtimeProperty("ModSettings.category", "NaturalFirstPerson-Category-BodyView")
  @runtimeProperty("ModSettings.category.order", "3")
  @runtimeProperty("ModSettings.displayName", "NaturalFirstPerson-Setting-bodyViewLandingFade")
  @runtimeProperty("ModSettings.description", "NaturalFirstPerson-Setting-bodyViewLandingFade-Description")
  @runtimeProperty("ModSettings.min", "0.0")
  @runtimeProperty("ModSettings.max", "2.0")
  @runtimeProperty("ModSettings.step", "0.05")
  public let bodyViewLandingFade: Float = 0.2;

  @runtimeProperty("ModSettings.mod", "NaturalFirstPerson-Mod")
  @runtimeProperty("ModSettings.category", "NaturalFirstPerson-Category-BodyView")
  @runtimeProperty("ModSettings.category.order", "3")
  @runtimeProperty("ModSettings.displayName", "NaturalFirstPerson-Setting-bodyViewVehicleExitDelay")
  @runtimeProperty("ModSettings.description", "NaturalFirstPerson-Setting-bodyViewVehicleExitDelay-Description")
  @runtimeProperty("ModSettings.min", "0.0")
  @runtimeProperty("ModSettings.max", "2.0")
  @runtimeProperty("ModSettings.step", "0.1")
  public let bodyViewVehicleExitDelay: Float = 0.6;

  @runtimeProperty("ModSettings.mod", "NaturalFirstPerson-Mod")
  @runtimeProperty("ModSettings.category", "NaturalFirstPerson-Category-BodyView")
  @runtimeProperty("ModSettings.category.order", "3")
  @runtimeProperty("ModSettings.displayName", "NaturalFirstPerson-Setting-bodyViewVehicleExitFade")
  @runtimeProperty("ModSettings.description", "NaturalFirstPerson-Setting-bodyViewVehicleExitFade-Description")
  @runtimeProperty("ModSettings.min", "0.0")
  @runtimeProperty("ModSettings.max", "2.0")
  @runtimeProperty("ModSettings.step", "0.05")
  public let bodyViewVehicleExitFade: Float = 0.15;

  @runtimeProperty("ModSettings.mod", "NaturalFirstPerson-Mod")
  @runtimeProperty("ModSettings.category", "NaturalFirstPerson-Category-BodyView")
  @runtimeProperty("ModSettings.category.order", "3")
  @runtimeProperty("ModSettings.displayName", "NaturalFirstPerson-Setting-bodyViewScanner")
  @runtimeProperty("ModSettings.description", "NaturalFirstPerson-Setting-bodyViewScanner-Description")
  public let bodyViewScanner: Bool = true;

  @runtimeProperty("ModSettings.mod", "NaturalFirstPerson-Mod")
  @runtimeProperty("ModSettings.category", "NaturalFirstPerson-Category-BodyView")
  @runtimeProperty("ModSettings.category.order", "3")
  @runtimeProperty("ModSettings.displayName", "NaturalFirstPerson-Setting-bodyViewRangedWeapon")
  @runtimeProperty("ModSettings.description", "NaturalFirstPerson-Setting-bodyViewRangedWeapon-Description")
  public let bodyViewRangedWeapon: Bool = false;

  @runtimeProperty("ModSettings.mod", "NaturalFirstPerson-Mod")
  @runtimeProperty("ModSettings.category", "NaturalFirstPerson-Category-BodyView")
  @runtimeProperty("ModSettings.category.order", "3")
  @runtimeProperty("ModSettings.displayName", "NaturalFirstPerson-Setting-bodyViewRangedAiming")
  @runtimeProperty("ModSettings.description", "NaturalFirstPerson-Setting-bodyViewRangedAiming-Description")
  public let bodyViewRangedAiming: Bool = false;

  @runtimeProperty("ModSettings.mod", "NaturalFirstPerson-Mod")
  @runtimeProperty("ModSettings.category", "NaturalFirstPerson-Category-BodyView")
  @runtimeProperty("ModSettings.category.order", "3")
  @runtimeProperty("ModSettings.displayName", "NaturalFirstPerson-Setting-bodyViewMeleeWeapon")
  @runtimeProperty("ModSettings.description", "NaturalFirstPerson-Setting-bodyViewMeleeWeapon-Description")
  public let bodyViewMeleeWeapon: Bool = false;

  @runtimeProperty("ModSettings.mod", "NaturalFirstPerson-Mod")
  @runtimeProperty("ModSettings.category", "NaturalFirstPerson-Category-BodyView")
  @runtimeProperty("ModSettings.category.order", "3")
  @runtimeProperty("ModSettings.displayName", "NaturalFirstPerson-Setting-bodyViewMeleeAiming")
  @runtimeProperty("ModSettings.description", "NaturalFirstPerson-Setting-bodyViewMeleeAiming-Description")
  public let bodyViewMeleeAiming: Bool = false;

  @runtimeProperty("ModSettings.mod", "NaturalFirstPerson-Mod")
  @runtimeProperty("ModSettings.category", "NaturalFirstPerson-Category-BodyView")
  @runtimeProperty("ModSettings.category.order", "3")
  @runtimeProperty("ModSettings.displayName", "NaturalFirstPerson-Setting-bodyViewInCombat")
  @runtimeProperty("ModSettings.description", "NaturalFirstPerson-Setting-bodyViewInCombat-Description")
  public let bodyViewInCombat: Bool = true;

  @runtimeProperty("ModSettings.mod", "NaturalFirstPerson-Mod")
  @runtimeProperty("ModSettings.category", "NaturalFirstPerson-Category-BodyView")
  @runtimeProperty("ModSettings.category.order", "3")
  @runtimeProperty("ModSettings.displayName", "NaturalFirstPerson-Setting-bodyViewInCover")
  @runtimeProperty("ModSettings.description", "NaturalFirstPerson-Setting-bodyViewInCover-Description")
  public let bodyViewInCover: Bool = true;

  @runtimeProperty("ModSettings.mod", "NaturalFirstPerson-Mod")
  @runtimeProperty("ModSettings.category", "NaturalFirstPerson-Category-BodyView")
  @runtimeProperty("ModSettings.category.order", "3")
  @runtimeProperty("ModSettings.displayName", "NaturalFirstPerson-Setting-bodyViewCarryingBody")
  @runtimeProperty("ModSettings.description", "NaturalFirstPerson-Setting-bodyViewCarryingBody-Description")
  public let bodyViewCarryingBody: Bool = false;

  @runtimeProperty("ModSettings.mod", "NaturalFirstPerson-Mod")
  @runtimeProperty("ModSettings.category", "NaturalFirstPerson-Category-BodyView")
  @runtimeProperty("ModSettings.category.order", "3")
  @runtimeProperty("ModSettings.displayName", "NaturalFirstPerson-Setting-bodyViewInWorkspot")
  @runtimeProperty("ModSettings.description", "NaturalFirstPerson-Setting-bodyViewInWorkspot-Description")
  public let bodyViewInWorkspot: Bool = false;

  @runtimeProperty("ModSettings.mod", "NaturalFirstPerson-Mod")
  @runtimeProperty("ModSettings.category", "NaturalFirstPerson-Category-BodyView")
  @runtimeProperty("ModSettings.category.order", "3")
  @runtimeProperty("ModSettings.displayName", "NaturalFirstPerson-Setting-bodyViewInScene")
  @runtimeProperty("ModSettings.description", "NaturalFirstPerson-Setting-bodyViewInScene-Description")
  public let bodyViewInScene: Bool = false;

  @runtimeProperty("ModSettings.mod", "NaturalFirstPerson-Mod")
  @runtimeProperty("ModSettings.category", "NaturalFirstPerson-Category-FreeLook")
  @runtimeProperty("ModSettings.category.order", "4")
  @runtimeProperty("ModSettings.displayName", "NaturalFirstPerson-Setting-freeLookEnabled")
  @runtimeProperty("ModSettings.description", "NaturalFirstPerson-Setting-freeLookEnabled-Description")
  public let freeLookEnabled: Bool = false;

  @runtimeProperty("ModSettings.mod", "NaturalFirstPerson-Mod")
  @runtimeProperty("ModSettings.category", "NaturalFirstPerson-Category-FreeLook")
  @runtimeProperty("ModSettings.category.order", "4")
  @runtimeProperty("ModSettings.displayName", "NaturalFirstPerson-Setting-naturalFirstPersonFreeLook")
  @runtimeProperty("ModSettings.description", "NaturalFirstPerson-Setting-naturalFirstPersonFreeLook-Description")
  public let naturalFirstPersonFreeLook: EInputKey = EInputKey.IK_Mouse4;

  @runtimeProperty("ModSettings.mod", "NaturalFirstPerson-Mod")
  @runtimeProperty("ModSettings.category", "NaturalFirstPerson-Category-FreeLook")
  @runtimeProperty("ModSettings.category.order", "4")
  @runtimeProperty("ModSettings.displayName", "NaturalFirstPerson-Setting-freeLookMouseSensitivity")
  @runtimeProperty("ModSettings.description", "NaturalFirstPerson-Setting-freeLookMouseSensitivity-Description")
  @runtimeProperty("ModSettings.min", "10")
  @runtimeProperty("ModSettings.max", "300")
  @runtimeProperty("ModSettings.step", "5")
  public let freeLookMouseSensitivity: Int32 = 100;

  @runtimeProperty("ModSettings.mod", "NaturalFirstPerson-Mod")
  @runtimeProperty("ModSettings.category", "NaturalFirstPerson-Category-FreeLook")
  @runtimeProperty("ModSettings.category.order", "4")
  @runtimeProperty("ModSettings.displayName", "NaturalFirstPerson-Setting-freeLookStickSpeed")
  @runtimeProperty("ModSettings.description", "NaturalFirstPerson-Setting-freeLookStickSpeed-Description")
  @runtimeProperty("ModSettings.min", "20")
  @runtimeProperty("ModSettings.max", "360")
  @runtimeProperty("ModSettings.step", "5")
  public let freeLookStickSpeed: Float = 90.0;

  @runtimeProperty("ModSettings.mod", "NaturalFirstPerson-Mod")
  @runtimeProperty("ModSettings.category", "NaturalFirstPerson-Category-FreeLook")
  @runtimeProperty("ModSettings.category.order", "4")
  @runtimeProperty("ModSettings.displayName", "NaturalFirstPerson-Setting-freeLookStickDeadzonePercent")
  @runtimeProperty("ModSettings.description", "NaturalFirstPerson-Setting-freeLookStickDeadzonePercent-Description")
  @runtimeProperty("ModSettings.min", "0")
  @runtimeProperty("ModSettings.max", "50")
  @runtimeProperty("ModSettings.step", "1")
  public let freeLookStickDeadzonePercent: Int32 = 10;

  @runtimeProperty("ModSettings.mod", "NaturalFirstPerson-Mod")
  @runtimeProperty("ModSettings.category", "NaturalFirstPerson-Category-FreeLook")
  @runtimeProperty("ModSettings.category.order", "4")
  @runtimeProperty("ModSettings.displayName", "NaturalFirstPerson-Setting-freeLookMaxTurn")
  @runtimeProperty("ModSettings.description", "NaturalFirstPerson-Setting-freeLookMaxTurn-Description")
  @runtimeProperty("ModSettings.min", "30")
  @runtimeProperty("ModSettings.max", "150")
  @runtimeProperty("ModSettings.step", "5")
  public let freeLookMaxTurn: Float = 90.0;

  @runtimeProperty("ModSettings.mod", "NaturalFirstPerson-Mod")
  @runtimeProperty("ModSettings.category", "NaturalFirstPerson-Category-FreeLook")
  @runtimeProperty("ModSettings.category.order", "4")
  @runtimeProperty("ModSettings.displayName", "NaturalFirstPerson-Setting-freeLookMaxTurnArmed")
  @runtimeProperty("ModSettings.description", "NaturalFirstPerson-Setting-freeLookMaxTurnArmed-Description")
  @runtimeProperty("ModSettings.min", "15")
  @runtimeProperty("ModSettings.max", "120")
  @runtimeProperty("ModSettings.step", "5")
  public let freeLookMaxTurnArmed: Float = 60.0;

  @runtimeProperty("ModSettings.mod", "NaturalFirstPerson-Mod")
  @runtimeProperty("ModSettings.category", "NaturalFirstPerson-Category-FreeLook")
  @runtimeProperty("ModSettings.category.order", "4")
  @runtimeProperty("ModSettings.displayName", "NaturalFirstPerson-Setting-freeLookMaxUp")
  @runtimeProperty("ModSettings.description", "NaturalFirstPerson-Setting-freeLookMaxUp-Description")
  @runtimeProperty("ModSettings.min", "20")
  @runtimeProperty("ModSettings.max", "80")
  @runtimeProperty("ModSettings.step", "5")
  public let freeLookMaxUp: Float = 80.0;

  @runtimeProperty("ModSettings.mod", "NaturalFirstPerson-Mod")
  @runtimeProperty("ModSettings.category", "NaturalFirstPerson-Category-FreeLook")
  @runtimeProperty("ModSettings.category.order", "4")
  @runtimeProperty("ModSettings.displayName", "NaturalFirstPerson-Setting-freeLookMaxDown")
  @runtimeProperty("ModSettings.description", "NaturalFirstPerson-Setting-freeLookMaxDown-Description")
  @runtimeProperty("ModSettings.min", "20")
  @runtimeProperty("ModSettings.max", "80")
  @runtimeProperty("ModSettings.step", "5")
  public let freeLookMaxDown: Float = 80.0;

  @runtimeProperty("ModSettings.mod", "NaturalFirstPerson-Mod")
  @runtimeProperty("ModSettings.category", "NaturalFirstPerson-Category-FreeLook")
  @runtimeProperty("ModSettings.category.order", "4")
  @runtimeProperty("ModSettings.displayName", "NaturalFirstPerson-Setting-freeLookMaxDownArmed")
  @runtimeProperty("ModSettings.description", "NaturalFirstPerson-Setting-freeLookMaxDownArmed-Description")
  @runtimeProperty("ModSettings.min", "20")
  @runtimeProperty("ModSettings.max", "80")
  @runtimeProperty("ModSettings.step", "5")
  public let freeLookMaxDownArmed: Float = 60.0;

  @runtimeProperty("ModSettings.mod", "NaturalFirstPerson-Mod")
  @runtimeProperty("ModSettings.category", "NaturalFirstPerson-Category-FreeLook")
  @runtimeProperty("ModSettings.category.order", "4")
  @runtimeProperty("ModSettings.displayName", "NaturalFirstPerson-Setting-freeLookSmoothing")
  @runtimeProperty("ModSettings.description", "NaturalFirstPerson-Setting-freeLookSmoothing-Description")
  @runtimeProperty("ModSettings.min", "0.0")
  @runtimeProperty("ModSettings.max", "0.5")
  @runtimeProperty("ModSettings.step", "0.01")
  public let freeLookSmoothing: Float = 0.0;

  @runtimeProperty("ModSettings.mod", "NaturalFirstPerson-Mod")
  @runtimeProperty("ModSettings.category", "NaturalFirstPerson-Category-FreeLook")
  @runtimeProperty("ModSettings.category.order", "4")
  @runtimeProperty("ModSettings.displayName", "NaturalFirstPerson-Setting-freeLookReturnTime")
  @runtimeProperty("ModSettings.description", "NaturalFirstPerson-Setting-freeLookReturnTime-Description")
  @runtimeProperty("ModSettings.min", "0.0")
  @runtimeProperty("ModSettings.max", "1.0")
  @runtimeProperty("ModSettings.step", "0.01")
  public let freeLookReturnTime: Float = 0.06;

  @runtimeProperty("ModSettings.mod", "NaturalFirstPerson-Mod")
  @runtimeProperty("ModSettings.category", "NaturalFirstPerson-Category-FreeLookSituations")
  @runtimeProperty("ModSettings.category.order", "5")
  @runtimeProperty("ModSettings.displayName", "NaturalFirstPerson-Setting-freeLookCrouching")
  @runtimeProperty("ModSettings.description", "NaturalFirstPerson-Setting-freeLookCrouching-Description")
  public let freeLookCrouching: Bool = true;

  @runtimeProperty("ModSettings.mod", "NaturalFirstPerson-Mod")
  @runtimeProperty("ModSettings.category", "NaturalFirstPerson-Category-FreeLookSituations")
  @runtimeProperty("ModSettings.category.order", "5")
  @runtimeProperty("ModSettings.displayName", "NaturalFirstPerson-Setting-freeLookSprinting")
  @runtimeProperty("ModSettings.description", "NaturalFirstPerson-Setting-freeLookSprinting-Description")
  public let freeLookSprinting: Bool = false;

  @runtimeProperty("ModSettings.mod", "NaturalFirstPerson-Mod")
  @runtimeProperty("ModSettings.category", "NaturalFirstPerson-Category-FreeLookSituations")
  @runtimeProperty("ModSettings.category.order", "5")
  @runtimeProperty("ModSettings.displayName", "NaturalFirstPerson-Setting-freeLookInAir")
  @runtimeProperty("ModSettings.description", "NaturalFirstPerson-Setting-freeLookInAir-Description")
  public let freeLookInAir: Bool = false;

  @runtimeProperty("ModSettings.mod", "NaturalFirstPerson-Mod")
  @runtimeProperty("ModSettings.category", "NaturalFirstPerson-Category-FreeLookSituations")
  @runtimeProperty("ModSettings.category.order", "5")
  @runtimeProperty("ModSettings.displayName", "NaturalFirstPerson-Setting-freeLookScanner")
  @runtimeProperty("ModSettings.description", "NaturalFirstPerson-Setting-freeLookScanner-Description")
  public let freeLookScanner: Bool = false;

  @runtimeProperty("ModSettings.mod", "NaturalFirstPerson-Mod")
  @runtimeProperty("ModSettings.category", "NaturalFirstPerson-Category-FreeLookSituations")
  @runtimeProperty("ModSettings.category.order", "5")
  @runtimeProperty("ModSettings.displayName", "NaturalFirstPerson-Setting-freeLookRangedWeapon")
  @runtimeProperty("ModSettings.description", "NaturalFirstPerson-Setting-freeLookRangedWeapon-Description")
  public let freeLookRangedWeapon: Bool = false;

  @runtimeProperty("ModSettings.mod", "NaturalFirstPerson-Mod")
  @runtimeProperty("ModSettings.category", "NaturalFirstPerson-Category-FreeLookSituations")
  @runtimeProperty("ModSettings.category.order", "5")
  @runtimeProperty("ModSettings.displayName", "NaturalFirstPerson-Setting-freeLookMeleeWeapon")
  @runtimeProperty("ModSettings.description", "NaturalFirstPerson-Setting-freeLookMeleeWeapon-Description")
  public let freeLookMeleeWeapon: Bool = false;

  @runtimeProperty("ModSettings.mod", "NaturalFirstPerson-Mod")
  @runtimeProperty("ModSettings.category", "NaturalFirstPerson-Category-FreeLookSituations")
  @runtimeProperty("ModSettings.category.order", "5")
  @runtimeProperty("ModSettings.displayName", "NaturalFirstPerson-Setting-freeLookAiming")
  @runtimeProperty("ModSettings.description", "NaturalFirstPerson-Setting-freeLookAiming-Description")
  public let freeLookAiming: Bool = false;

  @runtimeProperty("ModSettings.mod", "NaturalFirstPerson-Mod")
  @runtimeProperty("ModSettings.category", "NaturalFirstPerson-Category-FreeLookSituations")
  @runtimeProperty("ModSettings.category.order", "5")
  @runtimeProperty("ModSettings.displayName", "NaturalFirstPerson-Setting-freeLookInCombat")
  @runtimeProperty("ModSettings.description", "NaturalFirstPerson-Setting-freeLookInCombat-Description")
  public let freeLookInCombat: Bool = false;

  @runtimeProperty("ModSettings.mod", "NaturalFirstPerson-Mod")
  @runtimeProperty("ModSettings.category", "NaturalFirstPerson-Category-FreeLookSituations")
  @runtimeProperty("ModSettings.category.order", "5")
  @runtimeProperty("ModSettings.displayName", "NaturalFirstPerson-Setting-freeLookInCover")
  @runtimeProperty("ModSettings.description", "NaturalFirstPerson-Setting-freeLookInCover-Description")
  public let freeLookInCover: Bool = false;

  @runtimeProperty("ModSettings.mod", "NaturalFirstPerson-Mod")
  @runtimeProperty("ModSettings.category", "NaturalFirstPerson-Category-Debug")
  @runtimeProperty("ModSettings.category.order", "6")
  @runtimeProperty("ModSettings.displayName", "NaturalFirstPerson-Setting-debugHud")
  @runtimeProperty("ModSettings.description", "NaturalFirstPerson-Setting-debugHud-Description")
  public let debugHud: Bool = false;

  @runtimeProperty("ModSettings.mod", "NaturalFirstPerson-Mod")
  @runtimeProperty("ModSettings.category", "NaturalFirstPerson-Category-Debug")
  @runtimeProperty("ModSettings.category.order", "6")
  @runtimeProperty("ModSettings.displayName", "NaturalFirstPerson-Setting-debugHotkey")
  @runtimeProperty("ModSettings.description", "NaturalFirstPerson-Setting-debugHotkey-Description")
  public let debugHotkey: Bool = false;

  @runtimeProperty("ModSettings.mod", "NaturalFirstPerson-Mod")
  @runtimeProperty("ModSettings.category", "NaturalFirstPerson-Category-Debug")
  @runtimeProperty("ModSettings.category.order", "6")
  @runtimeProperty("ModSettings.displayName", "NaturalFirstPerson-Setting-naturalFirstPersonDebug")
  @runtimeProperty("ModSettings.description", "NaturalFirstPerson-Setting-naturalFirstPersonDebug-Description")
  public let naturalFirstPersonDebug: EInputKey = EInputKey.IK_End;
}

@if(ModuleExists("ModSettingsModule"))
public func ListenNaturalSettings(listener: ref<IScriptable>, listen: Bool) -> Void {
  if listen {
    ModSettings.RegisterListenerToModifications(listener);
  } else {
    ModSettings.UnregisterListenerToModifications(listener);
  }
}

@if(!ModuleExists("ModSettingsModule"))
public func ListenNaturalSettings(listener: ref<IScriptable>, listen: Bool) -> Void {}

@if(ModuleExists("ModSettingsModule"))
public func NaturalSettingsMenuAvailable() -> Bool = true;

@if(!ModuleExists("ModSettingsModule"))
public func NaturalSettingsMenuAvailable() -> Bool = false;
