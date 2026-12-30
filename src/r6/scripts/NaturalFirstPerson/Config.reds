module NaturalFirstPerson

public class NaturalFirstPersonConfig {
  @runtimeProperty("ModSettings.mod", "Natural First Person")
  @runtimeProperty("ModSettings.category", "General")
  @runtimeProperty("ModSettings.category.order", "0")
  @runtimeProperty("ModSettings.displayName", "Enabled")
  @runtimeProperty("ModSettings.description", "Turns all Natural First Person features on or off.")
  public let enabled: Bool = true;

  @runtimeProperty("ModSettings.mod", "Natural First Person")
  @runtimeProperty("ModSettings.category", "General")
  @runtimeProperty("ModSettings.category.order", "0")
  @runtimeProperty("ModSettings.displayName", "Toggle Mod")
  @runtimeProperty("ModSettings.description", "Requires Input Loader. Turns the mod off and on until the game is restarted. Only works while Enabled is on.")
  public let naturalFirstPersonToggle: EInputKey = EInputKey.IK_Delete;

  @runtimeProperty("ModSettings.mod", "Natural First Person")
  @runtimeProperty("ModSettings.category", "General")
  @runtimeProperty("ModSettings.category.order", "0")
  @runtimeProperty("ModSettings.displayName", "Fix Camera Drift")
  @runtimeProperty("ModSettings.description", "Some takedowns and animations from other mods start before the game reports them, so the mod cannot hand back the camera in time. If they save the camera when they start and restore it when they end, the camera stays shifted or tilted afterwards. With this on, the mod tries to reset the camera when that happens. It can also write to the camera while the body view is not active, so with several mods that move the camera, they can end up fighting over it, which can cause other problems. Only turn it on if you notice the drift, and use it with care.")
  public let fixCameraDrift: Bool = false;

  @runtimeProperty("ModSettings.mod", "Natural First Person")
  @runtimeProperty("ModSettings.category", "Head Model")
  @runtimeProperty("ModSettings.category.order", "1")
  @runtimeProperty("ModSettings.displayName", "Eyes Ahead Of Neck (Meters)")
  @runtimeProperty("ModSettings.description", "How far the eyes sit in front of the neck pivot.")
  @runtimeProperty("ModSettings.min", "0.0")
  @runtimeProperty("ModSettings.max", "0.20")
  @runtimeProperty("ModSettings.step", "0.005")
  public let headEyeAhead: Float = 0.05;

  @runtimeProperty("ModSettings.mod", "Natural First Person")
  @runtimeProperty("ModSettings.category", "Head Model")
  @runtimeProperty("ModSettings.category.order", "1")
  @runtimeProperty("ModSettings.displayName", "Eyes Ahead Of Neck While Walking (Meters)")
  @runtimeProperty("ModSettings.description", "How far the eyes sit in front of the neck pivot while walking or running.")
  @runtimeProperty("ModSettings.min", "0.0")
  @runtimeProperty("ModSettings.max", "0.20")
  @runtimeProperty("ModSettings.step", "0.005")
  public let headEyeAheadWalking: Float = 0.15;

  @runtimeProperty("ModSettings.mod", "Natural First Person")
  @runtimeProperty("ModSettings.category", "Head Model")
  @runtimeProperty("ModSettings.category.order", "1")
  @runtimeProperty("ModSettings.displayName", "Eyes Above Neck (Meters)")
  @runtimeProperty("ModSettings.description", "How far the eyes sit above the neck pivot.")
  @runtimeProperty("ModSettings.min", "-0.10")
  @runtimeProperty("ModSettings.max", "0.20")
  @runtimeProperty("ModSettings.step", "0.005")
  public let headEyeAbove: Float = 0.07;

  @runtimeProperty("ModSettings.mod", "Natural First Person")
  @runtimeProperty("ModSettings.category", "Head Model")
  @runtimeProperty("ModSettings.category.order", "1")
  @runtimeProperty("ModSettings.displayName", "Eyes Above Neck While Walking (Meters)")
  @runtimeProperty("ModSettings.description", "How far the eyes sit above the neck pivot while walking or running.")
  @runtimeProperty("ModSettings.min", "-0.10")
  @runtimeProperty("ModSettings.max", "0.20")
  @runtimeProperty("ModSettings.step", "0.005")
  public let headEyeAboveWalking: Float = 0.15;

  @runtimeProperty("ModSettings.mod", "Natural First Person")
  @runtimeProperty("ModSettings.category", "Head Model")
  @runtimeProperty("ModSettings.category.order", "1")
  @runtimeProperty("ModSettings.displayName", "Head Height (Meters)")
  @runtimeProperty("ModSettings.description", "Raises or lowers the camera above the body when looking down.")
  @runtimeProperty("ModSettings.min", "-0.10")
  @runtimeProperty("ModSettings.max", "0.10")
  @runtimeProperty("ModSettings.step", "0.005")
  public let headHeight: Float = 0.0;

  @runtimeProperty("ModSettings.mod", "Natural First Person")
  @runtimeProperty("ModSettings.category", "Head Model")
  @runtimeProperty("ModSettings.category.order", "1")
  @runtimeProperty("ModSettings.displayName", "Head Share Of Looking Down (Percent)")
  @runtimeProperty("ModSettings.description", "Share of the downward look done by nodding the head. The rest is done by the eyes.")
  @runtimeProperty("ModSettings.min", "0")
  @runtimeProperty("ModSettings.max", "100")
  @runtimeProperty("ModSettings.step", "5")
  public let headNodPercent: Int32 = 40;

  @runtimeProperty("ModSettings.mod", "Natural First Person")
  @runtimeProperty("ModSettings.category", "Head Model")
  @runtimeProperty("ModSettings.category.order", "1")
  @runtimeProperty("ModSettings.displayName", "Chin Tuck (Meters)")
  @runtimeProperty("ModSettings.description", "How far the head pulls back when looking all the way down.")
  @runtimeProperty("ModSettings.min", "0.0")
  @runtimeProperty("ModSettings.max", "0.25")
  @runtimeProperty("ModSettings.step", "0.005")
  public let headChinTuck: Float = 0.02;

  @runtimeProperty("ModSettings.mod", "Natural First Person")
  @runtimeProperty("ModSettings.category", "Head Model")
  @runtimeProperty("ModSettings.category.order", "1")
  @runtimeProperty("ModSettings.displayName", "Chin Tuck While Crouching (Meters)")
  @runtimeProperty("ModSettings.description", "Chin tuck used while crouching in place. Lower values keep the view further forward and avoid clipping into the body.")
  @runtimeProperty("ModSettings.min", "0.0")
  @runtimeProperty("ModSettings.max", "0.25")
  @runtimeProperty("ModSettings.step", "0.005")
  public let headChinTuckCrouching: Float = 0.18;

  @runtimeProperty("ModSettings.mod", "Natural First Person")
  @runtimeProperty("ModSettings.category", "Head Model")
  @runtimeProperty("ModSettings.category.order", "1")
  @runtimeProperty("ModSettings.displayName", "Chin Tuck While Crouch Walking (Meters)")
  @runtimeProperty("ModSettings.description", "Chin tuck used while moving crouched. Lower values keep the view further forward and avoid clipping into the body.")
  @runtimeProperty("ModSettings.min", "0.0")
  @runtimeProperty("ModSettings.max", "0.25")
  @runtimeProperty("ModSettings.step", "0.005")
  public let headChinTuckCrouchWalking: Float = 0.15;

  @runtimeProperty("ModSettings.mod", "Natural First Person")
  @runtimeProperty("ModSettings.category", "Head Model")
  @runtimeProperty("ModSettings.category.order", "1")
  @runtimeProperty("ModSettings.displayName", "Chin Tuck While Running (Meters)")
  @runtimeProperty("ModSettings.description", "Chin tuck used while running. Lower values keep the view further forward and avoid clipping into the body.")
  @runtimeProperty("ModSettings.min", "0.0")
  @runtimeProperty("ModSettings.max", "0.25")
  @runtimeProperty("ModSettings.step", "0.005")
  public let headChinTuckRunning: Float = 0.0;

  @runtimeProperty("ModSettings.mod", "Natural First Person")
  @runtimeProperty("ModSettings.category", "Head Model")
  @runtimeProperty("ModSettings.category.order", "1")
  @runtimeProperty("ModSettings.displayName", "Look Reach (Degrees)")
  @runtimeProperty("ModSettings.description", "Extra downward view in the lower half of the look-down range.")
  @runtimeProperty("ModSettings.min", "0.0")
  @runtimeProperty("ModSettings.max", "16.0")
  @runtimeProperty("ModSettings.step", "0.5")
  public let headLookReach: Float = 8.0;

  @runtimeProperty("ModSettings.mod", "Natural First Person")
  @runtimeProperty("ModSettings.category", "Head Model")
  @runtimeProperty("ModSettings.category.order", "1")
  @runtimeProperty("ModSettings.displayName", "Crouch Bend (Percent)")
  @runtimeProperty("ModSettings.description", "Strengthens the head movement while crouching. 100 keeps it the same as standing.")
  @runtimeProperty("ModSettings.min", "100")
  @runtimeProperty("ModSettings.max", "200")
  @runtimeProperty("ModSettings.step", "5")
  public let headCrouchBendPercent: Int32 = 125;

  @runtimeProperty("ModSettings.mod", "Natural First Person")
  @runtimeProperty("ModSettings.category", "Head Model With Weapon")
  @runtimeProperty("ModSettings.category.order", "2")
  @runtimeProperty("ModSettings.displayName", "Eyes Above Neck (Meters)")
  @runtimeProperty("ModSettings.description", "How far the eyes sit above the neck pivot. Used with a weapon drawn when the body view is on for it.")
  @runtimeProperty("ModSettings.min", "-0.10")
  @runtimeProperty("ModSettings.max", "0.20")
  @runtimeProperty("ModSettings.step", "0.005")
  public let weaponEyeAbove: Float = 0.12;

  @runtimeProperty("ModSettings.mod", "Natural First Person")
  @runtimeProperty("ModSettings.category", "Head Model With Weapon")
  @runtimeProperty("ModSettings.category.order", "2")
  @runtimeProperty("ModSettings.displayName", "Head Height (Meters)")
  @runtimeProperty("ModSettings.description", "Raises or lowers the camera above the body when looking down. Used with a weapon drawn when the body view is on for it.")
  @runtimeProperty("ModSettings.min", "-0.10")
  @runtimeProperty("ModSettings.max", "0.10")
  @runtimeProperty("ModSettings.step", "0.005")
  public let weaponHeadHeight: Float = 0.04;

  @runtimeProperty("ModSettings.mod", "Natural First Person")
  @runtimeProperty("ModSettings.category", "Head Model With Weapon")
  @runtimeProperty("ModSettings.category.order", "2")
  @runtimeProperty("ModSettings.displayName", "Head Share Of Looking Down (Percent)")
  @runtimeProperty("ModSettings.description", "Share of the downward look done by nodding the head. The rest is done by the eyes. Used with a weapon drawn when the body view is on for it.")
  @runtimeProperty("ModSettings.min", "0")
  @runtimeProperty("ModSettings.max", "100")
  @runtimeProperty("ModSettings.step", "5")
  public let weaponNodPercent: Int32 = 100;

  @runtimeProperty("ModSettings.mod", "Natural First Person")
  @runtimeProperty("ModSettings.category", "Head Model With Weapon")
  @runtimeProperty("ModSettings.category.order", "2")
  @runtimeProperty("ModSettings.displayName", "Chin Tuck While Crouching (Meters)")
  @runtimeProperty("ModSettings.description", "Chin tuck used while crouching in place. Lower values keep the view further forward and avoid clipping into the body. Used with a weapon drawn when the body view is on for it.")
  @runtimeProperty("ModSettings.min", "0.0")
  @runtimeProperty("ModSettings.max", "0.25")
  @runtimeProperty("ModSettings.step", "0.005")
  public let weaponChinTuckCrouching: Float = 0.05;

  @runtimeProperty("ModSettings.mod", "Natural First Person")
  @runtimeProperty("ModSettings.category", "Head Model With Weapon")
  @runtimeProperty("ModSettings.category.order", "2")
  @runtimeProperty("ModSettings.displayName", "Chin Tuck While Crouch Walking (Meters)")
  @runtimeProperty("ModSettings.description", "Chin tuck used while moving crouched. Lower values keep the view further forward and avoid clipping into the body. Used with a weapon drawn when the body view is on for it.")
  @runtimeProperty("ModSettings.min", "0.0")
  @runtimeProperty("ModSettings.max", "0.25")
  @runtimeProperty("ModSettings.step", "0.005")
  public let weaponChinTuckCrouchWalking: Float = 0.02;

  @runtimeProperty("ModSettings.mod", "Natural First Person")
  @runtimeProperty("ModSettings.category", "Head Model With Weapon")
  @runtimeProperty("ModSettings.category.order", "2")
  @runtimeProperty("ModSettings.displayName", "Look Reach (Degrees)")
  @runtimeProperty("ModSettings.description", "Extra downward view in the lower half of the look-down range. Used with a weapon drawn when the body view is on for it.")
  @runtimeProperty("ModSettings.min", "0.0")
  @runtimeProperty("ModSettings.max", "16.0")
  @runtimeProperty("ModSettings.step", "0.5")
  public let weaponLookReach: Float = 12.0;

  @runtimeProperty("ModSettings.mod", "Natural First Person")
  @runtimeProperty("ModSettings.category", "Body View")
  @runtimeProperty("ModSettings.category.order", "3")
  @runtimeProperty("ModSettings.displayName", "Start Angle (Degrees)")
  @runtimeProperty("ModSettings.description", "How far you have to look down before the body view starts. Above that, the camera is left to the game. Lower values make the transition into the body view softer, but the mod then also takes over the camera during normal play whenever you look down a little.")
  @runtimeProperty("ModSettings.min", "10.0")
  @runtimeProperty("ModSettings.max", "50.0")
  @runtimeProperty("ModSettings.step", "1.0")
  public let bodyViewStartAngle: Float = 40.0;

  @runtimeProperty("ModSettings.mod", "Natural First Person")
  @runtimeProperty("ModSettings.category", "Body View")
  @runtimeProperty("ModSettings.category.order", "3")
  @runtimeProperty("ModSettings.displayName", "While Crouching")
  @runtimeProperty("ModSettings.description", "Shows the body view while crouching. When off, the camera is handed back to the game.")
  public let bodyViewCrouching: Bool = true;

  @runtimeProperty("ModSettings.mod", "Natural First Person")
  @runtimeProperty("ModSettings.category", "Body View")
  @runtimeProperty("ModSettings.category.order", "3")
  @runtimeProperty("ModSettings.displayName", "While Sprinting")
  @runtimeProperty("ModSettings.description", "Shows the body view while sprinting. When off, the camera is handed back to the game.")
  public let bodyViewSprinting: Bool = true;

  @runtimeProperty("ModSettings.mod", "Natural First Person")
  @runtimeProperty("ModSettings.category", "Body View")
  @runtimeProperty("ModSettings.category.order", "3")
  @runtimeProperty("ModSettings.displayName", "In The Air")
  @runtimeProperty("ModSettings.description", "Shows the body view while jumping or falling. When off, the camera is handed back to the game.")
  public let bodyViewInAir: Bool = false;

  @runtimeProperty("ModSettings.mod", "Natural First Person")
  @runtimeProperty("ModSettings.category", "Body View")
  @runtimeProperty("ModSettings.category.order", "3")
  @runtimeProperty("ModSettings.displayName", "Landing Delay (Seconds)")
  @runtimeProperty("ModSettings.description", "How long the body view stays hidden after landing. 0 turns the delay off.")
  @runtimeProperty("ModSettings.min", "0.0")
  @runtimeProperty("ModSettings.max", "3.0")
  @runtimeProperty("ModSettings.step", "0.1")
  public let bodyViewLandingDelay: Float = 0.3;

  @runtimeProperty("ModSettings.mod", "Natural First Person")
  @runtimeProperty("ModSettings.category", "Body View")
  @runtimeProperty("ModSettings.category.order", "3")
  @runtimeProperty("ModSettings.displayName", "Landing Fade (Seconds)")
  @runtimeProperty("ModSettings.description", "How long the body view takes to fade back in after the landing delay. 0 turns the fade off.")
  @runtimeProperty("ModSettings.min", "0.0")
  @runtimeProperty("ModSettings.max", "2.0")
  @runtimeProperty("ModSettings.step", "0.05")
  public let bodyViewLandingFade: Float = 0.2;

  @runtimeProperty("ModSettings.mod", "Natural First Person")
  @runtimeProperty("ModSettings.category", "Body View")
  @runtimeProperty("ModSettings.category.order", "3")
  @runtimeProperty("ModSettings.displayName", "Vehicle Exit Delay (Seconds)")
  @runtimeProperty("ModSettings.description", "How long the body view stays hidden after getting out of a vehicle. 0 turns the delay off.")
  @runtimeProperty("ModSettings.min", "0.0")
  @runtimeProperty("ModSettings.max", "2.0")
  @runtimeProperty("ModSettings.step", "0.1")
  public let bodyViewVehicleExitDelay: Float = 0.6;

  @runtimeProperty("ModSettings.mod", "Natural First Person")
  @runtimeProperty("ModSettings.category", "Body View")
  @runtimeProperty("ModSettings.category.order", "3")
  @runtimeProperty("ModSettings.displayName", "Vehicle Exit Fade (Seconds)")
  @runtimeProperty("ModSettings.description", "How long the body view takes to fade back in after the vehicle exit delay. 0 turns the fade off.")
  @runtimeProperty("ModSettings.min", "0.0")
  @runtimeProperty("ModSettings.max", "2.0")
  @runtimeProperty("ModSettings.step", "0.05")
  public let bodyViewVehicleExitFade: Float = 0.15;

  @runtimeProperty("ModSettings.mod", "Natural First Person")
  @runtimeProperty("ModSettings.category", "Body View")
  @runtimeProperty("ModSettings.category.order", "3")
  @runtimeProperty("ModSettings.displayName", "With Scanner Open")
  @runtimeProperty("ModSettings.description", "Shows the body view while the scanner is open. When off, the camera is handed back to the game.")
  public let bodyViewScanner: Bool = true;

  @runtimeProperty("ModSettings.mod", "Natural First Person")
  @runtimeProperty("ModSettings.category", "Body View")
  @runtimeProperty("ModSettings.category.order", "3")
  @runtimeProperty("ModSettings.displayName", "With Ranged Weapon")
  @runtimeProperty("ModSettings.description", "Shows the body view while a ranged weapon is drawn. When off, the camera is handed back to the game.")
  public let bodyViewRangedWeapon: Bool = false;

  @runtimeProperty("ModSettings.mod", "Natural First Person")
  @runtimeProperty("ModSettings.category", "Body View")
  @runtimeProperty("ModSettings.category.order", "3")
  @runtimeProperty("ModSettings.displayName", "    While Aiming")
  @runtimeProperty("ModSettings.description", "Keeps the body view while aiming a ranged weapon. Only applies when With Ranged Weapon is on. Turning this on breaks aiming, once the body view kicks in, shots no longer land where you aim.")
  public let bodyViewRangedAiming: Bool = false;

  @runtimeProperty("ModSettings.mod", "Natural First Person")
  @runtimeProperty("ModSettings.category", "Body View")
  @runtimeProperty("ModSettings.category.order", "3")
  @runtimeProperty("ModSettings.displayName", "With Melee Weapon")
  @runtimeProperty("ModSettings.description", "Shows the body view while a melee weapon is drawn. When off, the camera is handed back to the game.")
  public let bodyViewMeleeWeapon: Bool = false;

  @runtimeProperty("ModSettings.mod", "Natural First Person")
  @runtimeProperty("ModSettings.category", "Body View")
  @runtimeProperty("ModSettings.category.order", "3")
  @runtimeProperty("ModSettings.displayName", "    While Aiming")
  @runtimeProperty("ModSettings.description", "Keeps the body view while aiming a melee weapon. Only applies when With Melee Weapon is on. Turning this on breaks aiming, once the body view kicks in, thrown knives no longer land where you aim.")
  public let bodyViewMeleeAiming: Bool = false;

  @runtimeProperty("ModSettings.mod", "Natural First Person")
  @runtimeProperty("ModSettings.category", "Body View")
  @runtimeProperty("ModSettings.category.order", "3")
  @runtimeProperty("ModSettings.displayName", "In Combat")
  @runtimeProperty("ModSettings.description", "Shows the body view while in combat. When off, the camera is handed back to the game.")
  public let bodyViewInCombat: Bool = true;

  @runtimeProperty("ModSettings.mod", "Natural First Person")
  @runtimeProperty("ModSettings.category", "Body View")
  @runtimeProperty("ModSettings.category.order", "3")
  @runtimeProperty("ModSettings.displayName", "In Cover")
  @runtimeProperty("ModSettings.description", "Shows the body view while in cover. When off, the camera is handed back to the game.")
  public let bodyViewInCover: Bool = true;

  @runtimeProperty("ModSettings.mod", "Natural First Person")
  @runtimeProperty("ModSettings.category", "Body View")
  @runtimeProperty("ModSettings.category.order", "3")
  @runtimeProperty("ModSettings.displayName", "While Carrying A Body")
  @runtimeProperty("ModSettings.description", "Shows the body view while carrying a body. When off, the camera is handed back to the game. Turning this on can lead to unwanted behavior. If you do, a Start Angle of 40 is recommended to soften it.")
  public let bodyViewCarryingBody: Bool = false;

  @runtimeProperty("ModSettings.mod", "Natural First Person")
  @runtimeProperty("ModSettings.category", "Body View")
  @runtimeProperty("ModSettings.category.order", "3")
  @runtimeProperty("ModSettings.displayName", "In Workspots")
  @runtimeProperty("ModSettings.description", "Shows the body view while V is in a workspot, such as sitting or animations from other mods. When off, the camera is handed back to the game. Turning this on can lead to unwanted behavior.")
  public let bodyViewInWorkspot: Bool = false;

  @runtimeProperty("ModSettings.mod", "Natural First Person")
  @runtimeProperty("ModSettings.category", "Body View")
  @runtimeProperty("ModSettings.category.order", "3")
  @runtimeProperty("ModSettings.displayName", "In Scenes")
  @runtimeProperty("ModSettings.description", "Shows the body view during scenes. When off, the camera is handed back to the game. Turning this on can lead to unwanted behavior.")
  public let bodyViewInScene: Bool = false;

  @runtimeProperty("ModSettings.mod", "Natural First Person")
  @runtimeProperty("ModSettings.category", "Free Look")
  @runtimeProperty("ModSettings.category.order", "4")
  @runtimeProperty("ModSettings.displayName", "Free Look")
  @runtimeProperty("ModSettings.description", "Hold the free look key to turn your head without turning your body.")
  public let freeLookEnabled: Bool = false;

  @runtimeProperty("ModSettings.mod", "Natural First Person")
  @runtimeProperty("ModSettings.category", "Free Look")
  @runtimeProperty("ModSettings.category.order", "4")
  @runtimeProperty("ModSettings.displayName", "Free Look (Hold)")
  @runtimeProperty("ModSettings.description", "Requires Input Loader. Only works while Free Look is on.")
  public let naturalFirstPersonFreeLook: EInputKey = EInputKey.IK_Mouse4;

  @runtimeProperty("ModSettings.mod", "Natural First Person")
  @runtimeProperty("ModSettings.category", "Free Look")
  @runtimeProperty("ModSettings.category.order", "4")
  @runtimeProperty("ModSettings.displayName", "Mouse Sensitivity (Percent)")
  @runtimeProperty("ModSettings.description", "How fast the head turns with the mouse. 100 roughly matches the game's own mouse sensitivity 3.")
  @runtimeProperty("ModSettings.min", "10")
  @runtimeProperty("ModSettings.max", "300")
  @runtimeProperty("ModSettings.step", "5")
  public let freeLookMouseSensitivity: Int32 = 100;

  @runtimeProperty("ModSettings.mod", "Natural First Person")
  @runtimeProperty("ModSettings.category", "Free Look")
  @runtimeProperty("ModSettings.category.order", "4")
  @runtimeProperty("ModSettings.displayName", "Stick Speed (Degrees Per Second)")
  @runtimeProperty("ModSettings.description", "How fast the head turns with the stick fully pushed.")
  @runtimeProperty("ModSettings.min", "20")
  @runtimeProperty("ModSettings.max", "360")
  @runtimeProperty("ModSettings.step", "5")
  public let freeLookStickSpeed: Float = 90.0;

  @runtimeProperty("ModSettings.mod", "Natural First Person")
  @runtimeProperty("ModSettings.category", "Free Look")
  @runtimeProperty("ModSettings.category.order", "4")
  @runtimeProperty("ModSettings.displayName", "Stick Deadzone (Percent)")
  @runtimeProperty("ModSettings.description", "Stick movement below this share is ignored.")
  @runtimeProperty("ModSettings.min", "0")
  @runtimeProperty("ModSettings.max", "50")
  @runtimeProperty("ModSettings.step", "1")
  public let freeLookStickDeadzonePercent: Int32 = 10;

  @runtimeProperty("ModSettings.mod", "Natural First Person")
  @runtimeProperty("ModSettings.category", "Free Look")
  @runtimeProperty("ModSettings.category.order", "4")
  @runtimeProperty("ModSettings.displayName", "Head Turn (Degrees)")
  @runtimeProperty("ModSettings.description", "How far the head turns to each side without a weapon.")
  @runtimeProperty("ModSettings.min", "30")
  @runtimeProperty("ModSettings.max", "150")
  @runtimeProperty("ModSettings.step", "5")
  public let freeLookMaxTurn: Float = 90.0;

  @runtimeProperty("ModSettings.mod", "Natural First Person")
  @runtimeProperty("ModSettings.category", "Free Look")
  @runtimeProperty("ModSettings.category.order", "4")
  @runtimeProperty("ModSettings.displayName", "Head Turn With Weapon (Degrees)")
  @runtimeProperty("ModSettings.description", "How far the head turns to each side with a weapon drawn.")
  @runtimeProperty("ModSettings.min", "15")
  @runtimeProperty("ModSettings.max", "120")
  @runtimeProperty("ModSettings.step", "5")
  public let freeLookMaxTurnArmed: Float = 60.0;

  @runtimeProperty("ModSettings.mod", "Natural First Person")
  @runtimeProperty("ModSettings.category", "Free Look")
  @runtimeProperty("ModSettings.category.order", "4")
  @runtimeProperty("ModSettings.displayName", "Look Up (Degrees)")
  @runtimeProperty("ModSettings.description", "How far up you can look. Turning the head reduces it.")
  @runtimeProperty("ModSettings.min", "20")
  @runtimeProperty("ModSettings.max", "80")
  @runtimeProperty("ModSettings.step", "5")
  public let freeLookMaxUp: Float = 80.0;

  @runtimeProperty("ModSettings.mod", "Natural First Person")
  @runtimeProperty("ModSettings.category", "Free Look")
  @runtimeProperty("ModSettings.category.order", "4")
  @runtimeProperty("ModSettings.displayName", "Look Down (Degrees)")
  @runtimeProperty("ModSettings.description", "How far down you can look. Turning the head reduces it.")
  @runtimeProperty("ModSettings.min", "20")
  @runtimeProperty("ModSettings.max", "80")
  @runtimeProperty("ModSettings.step", "5")
  public let freeLookMaxDown: Float = 80.0;

  @runtimeProperty("ModSettings.mod", "Natural First Person")
  @runtimeProperty("ModSettings.category", "Free Look")
  @runtimeProperty("ModSettings.category.order", "4")
  @runtimeProperty("ModSettings.displayName", "Look Down With Weapon (Degrees)")
  @runtimeProperty("ModSettings.description", "How far down you can look with a weapon drawn. Turning the head reduces it.")
  @runtimeProperty("ModSettings.min", "20")
  @runtimeProperty("ModSettings.max", "80")
  @runtimeProperty("ModSettings.step", "5")
  public let freeLookMaxDownArmed: Float = 60.0;

  @runtimeProperty("ModSettings.mod", "Natural First Person")
  @runtimeProperty("ModSettings.category", "Free Look")
  @runtimeProperty("ModSettings.category.order", "4")
  @runtimeProperty("ModSettings.displayName", "Smoothness (Seconds)")
  @runtimeProperty("ModSettings.description", "0 follows input directly. Higher values ease the head movement.")
  @runtimeProperty("ModSettings.min", "0.0")
  @runtimeProperty("ModSettings.max", "0.5")
  @runtimeProperty("ModSettings.step", "0.01")
  public let freeLookSmoothing: Float = 0.0;

  @runtimeProperty("ModSettings.mod", "Natural First Person")
  @runtimeProperty("ModSettings.category", "Free Look")
  @runtimeProperty("ModSettings.category.order", "4")
  @runtimeProperty("ModSettings.displayName", "Return Time (Seconds)")
  @runtimeProperty("ModSettings.description", "How long the head takes to return after releasing the key. 0 snaps back.")
  @runtimeProperty("ModSettings.min", "0.0")
  @runtimeProperty("ModSettings.max", "1.0")
  @runtimeProperty("ModSettings.step", "0.01")
  public let freeLookReturnTime: Float = 0.06;

  @runtimeProperty("ModSettings.mod", "Natural First Person")
  @runtimeProperty("ModSettings.category", "Free Look Situations")
  @runtimeProperty("ModSettings.category.order", "5")
  @runtimeProperty("ModSettings.displayName", "While Crouching")
  @runtimeProperty("ModSettings.description", "Allows free look while crouching. Only applies when free look is on.")
  public let freeLookCrouching: Bool = true;

  @runtimeProperty("ModSettings.mod", "Natural First Person")
  @runtimeProperty("ModSettings.category", "Free Look Situations")
  @runtimeProperty("ModSettings.category.order", "5")
  @runtimeProperty("ModSettings.displayName", "While Sprinting")
  @runtimeProperty("ModSettings.description", "Allows free look while sprinting. Only applies when free look is on.")
  public let freeLookSprinting: Bool = false;

  @runtimeProperty("ModSettings.mod", "Natural First Person")
  @runtimeProperty("ModSettings.category", "Free Look Situations")
  @runtimeProperty("ModSettings.category.order", "5")
  @runtimeProperty("ModSettings.displayName", "In The Air")
  @runtimeProperty("ModSettings.description", "Allows free look while jumping or falling. Only applies when free look is on.")
  public let freeLookInAir: Bool = false;

  @runtimeProperty("ModSettings.mod", "Natural First Person")
  @runtimeProperty("ModSettings.category", "Free Look Situations")
  @runtimeProperty("ModSettings.category.order", "5")
  @runtimeProperty("ModSettings.displayName", "With Scanner Open")
  @runtimeProperty("ModSettings.description", "Allows free look while the scanner is open. Only applies when free look is on.")
  public let freeLookScanner: Bool = false;

  @runtimeProperty("ModSettings.mod", "Natural First Person")
  @runtimeProperty("ModSettings.category", "Free Look Situations")
  @runtimeProperty("ModSettings.category.order", "5")
  @runtimeProperty("ModSettings.displayName", "With Ranged Weapon")
  @runtimeProperty("ModSettings.description", "Allows free look while a ranged weapon is drawn. Only applies when free look is on.")
  public let freeLookRangedWeapon: Bool = false;

  @runtimeProperty("ModSettings.mod", "Natural First Person")
  @runtimeProperty("ModSettings.category", "Free Look Situations")
  @runtimeProperty("ModSettings.category.order", "5")
  @runtimeProperty("ModSettings.displayName", "With Melee Weapon")
  @runtimeProperty("ModSettings.description", "Allows free look while a melee weapon is drawn. Only applies when free look is on.")
  public let freeLookMeleeWeapon: Bool = false;

  @runtimeProperty("ModSettings.mod", "Natural First Person")
  @runtimeProperty("ModSettings.category", "Free Look Situations")
  @runtimeProperty("ModSettings.category.order", "5")
  @runtimeProperty("ModSettings.displayName", "While Aiming")
  @runtimeProperty("ModSettings.description", "Allows free look while aiming down sights. Only applies when free look is on.")
  public let freeLookAiming: Bool = false;

  @runtimeProperty("ModSettings.mod", "Natural First Person")
  @runtimeProperty("ModSettings.category", "Free Look Situations")
  @runtimeProperty("ModSettings.category.order", "5")
  @runtimeProperty("ModSettings.displayName", "In Combat")
  @runtimeProperty("ModSettings.description", "Allows free look while in combat. Only applies when free look is on.")
  public let freeLookInCombat: Bool = false;

  @runtimeProperty("ModSettings.mod", "Natural First Person")
  @runtimeProperty("ModSettings.category", "Free Look Situations")
  @runtimeProperty("ModSettings.category.order", "5")
  @runtimeProperty("ModSettings.displayName", "In Cover")
  @runtimeProperty("ModSettings.description", "Allows free look while in cover. Only applies when free look is on.")
  public let freeLookInCover: Bool = false;

  @runtimeProperty("ModSettings.mod", "Natural First Person")
  @runtimeProperty("ModSettings.category", "Debug")
  @runtimeProperty("ModSettings.category.order", "6")
  @runtimeProperty("ModSettings.displayName", "Debug HUD")
  @runtimeProperty("ModSettings.description", "Shows the internal state on screen. Requires Codeware.")
  public let debugHud: Bool = false;

  @runtimeProperty("ModSettings.mod", "Natural First Person")
  @runtimeProperty("ModSettings.category", "Debug")
  @runtimeProperty("ModSettings.category.order", "6")
  @runtimeProperty("ModSettings.displayName", "Debug Hotkey")
  @runtimeProperty("ModSettings.description", "Allows showing and hiding the Debug HUD with the key below.")
  public let debugHotkey: Bool = false;

  @runtimeProperty("ModSettings.mod", "Natural First Person")
  @runtimeProperty("ModSettings.category", "Debug")
  @runtimeProperty("ModSettings.category.order", "6")
  @runtimeProperty("ModSettings.displayName", "Toggle Debug HUD")
  @runtimeProperty("ModSettings.description", "Requires Input Loader. Shows or hides the Debug HUD without changing the Debug HUD setting. Only works while Debug Hotkey is on.")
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
