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
  @runtimeProperty("ModSettings.displayName", "NPCs look at your head")
  @runtimeProperty("ModSettings.description", "NPCs that look at V aim their gaze at the head instead of the chest.")
  public let npcHeadTarget: Bool = true;

  @runtimeProperty("ModSettings.mod", "Natural First Person")
  @runtimeProperty("ModSettings.category", "Free look")
  @runtimeProperty("ModSettings.category.order", "1")
  @runtimeProperty("ModSettings.displayName", "Free look")
  @runtimeProperty("ModSettings.description", "Hold the free look key to turn your head without turning your body.")
  public let freeLookEnabled: Bool = false;

  @runtimeProperty("ModSettings.mod", "Natural First Person")
  @runtimeProperty("ModSettings.category", "Free look")
  @runtimeProperty("ModSettings.category.order", "1")
  @runtimeProperty("ModSettings.displayName", "Mouse sensitivity (percent)")
  @runtimeProperty("ModSettings.description", "How fast the head turns with the mouse. 100 roughly matches the game's own mouse sensitivity 3.")
  @runtimeProperty("ModSettings.min", "10")
  @runtimeProperty("ModSettings.max", "300")
  @runtimeProperty("ModSettings.step", "5")
  public let freeLookMouseSensitivity: Int32 = 100;

  @runtimeProperty("ModSettings.mod", "Natural First Person")
  @runtimeProperty("ModSettings.category", "Free look")
  @runtimeProperty("ModSettings.category.order", "1")
  @runtimeProperty("ModSettings.displayName", "Stick speed (degrees per second)")
  @runtimeProperty("ModSettings.description", "How fast the head turns with the stick fully pushed.")
  @runtimeProperty("ModSettings.min", "20")
  @runtimeProperty("ModSettings.max", "360")
  @runtimeProperty("ModSettings.step", "5")
  public let freeLookStickSpeed: Float = 90.0;

  @runtimeProperty("ModSettings.mod", "Natural First Person")
  @runtimeProperty("ModSettings.category", "Free look")
  @runtimeProperty("ModSettings.category.order", "1")
  @runtimeProperty("ModSettings.displayName", "Stick deadzone")
  @runtimeProperty("ModSettings.description", "Stick movement below this share is ignored.")
  @runtimeProperty("ModSettings.min", "0.0")
  @runtimeProperty("ModSettings.max", "0.5")
  @runtimeProperty("ModSettings.step", "0.01")
  public let freeLookStickDeadzone: Float = 0.10;

  @runtimeProperty("ModSettings.mod", "Natural First Person")
  @runtimeProperty("ModSettings.category", "Free look")
  @runtimeProperty("ModSettings.category.order", "1")
  @runtimeProperty("ModSettings.displayName", "Head turn (degrees)")
  @runtimeProperty("ModSettings.description", "How far the head turns to each side without a weapon.")
  @runtimeProperty("ModSettings.min", "30")
  @runtimeProperty("ModSettings.max", "150")
  @runtimeProperty("ModSettings.step", "5")
  public let freeLookMaxTurn: Float = 90.0;

  @runtimeProperty("ModSettings.mod", "Natural First Person")
  @runtimeProperty("ModSettings.category", "Free look")
  @runtimeProperty("ModSettings.category.order", "1")
  @runtimeProperty("ModSettings.displayName", "Head turn with weapon (degrees)")
  @runtimeProperty("ModSettings.description", "How far the head turns to each side with a weapon drawn.")
  @runtimeProperty("ModSettings.min", "15")
  @runtimeProperty("ModSettings.max", "120")
  @runtimeProperty("ModSettings.step", "5")
  public let freeLookMaxTurnArmed: Float = 60.0;

  @runtimeProperty("ModSettings.mod", "Natural First Person")
  @runtimeProperty("ModSettings.category", "Free look")
  @runtimeProperty("ModSettings.category.order", "1")
  @runtimeProperty("ModSettings.displayName", "Look up (degrees)")
  @runtimeProperty("ModSettings.description", "How far up you can look. Turning the head reduces it.")
  @runtimeProperty("ModSettings.min", "20")
  @runtimeProperty("ModSettings.max", "80")
  @runtimeProperty("ModSettings.step", "5")
  public let freeLookMaxUp: Float = 80.0;

  @runtimeProperty("ModSettings.mod", "Natural First Person")
  @runtimeProperty("ModSettings.category", "Free look")
  @runtimeProperty("ModSettings.category.order", "1")
  @runtimeProperty("ModSettings.displayName", "Look down (degrees)")
  @runtimeProperty("ModSettings.description", "How far down you can look. Turning the head reduces it.")
  @runtimeProperty("ModSettings.min", "20")
  @runtimeProperty("ModSettings.max", "80")
  @runtimeProperty("ModSettings.step", "5")
  public let freeLookMaxDown: Float = 80.0;

  @runtimeProperty("ModSettings.mod", "Natural First Person")
  @runtimeProperty("ModSettings.category", "Free look")
  @runtimeProperty("ModSettings.category.order", "1")
  @runtimeProperty("ModSettings.displayName", "Look down with weapon (degrees)")
  @runtimeProperty("ModSettings.description", "How far down you can look with a weapon drawn. Turning the head reduces it.")
  @runtimeProperty("ModSettings.min", "20")
  @runtimeProperty("ModSettings.max", "80")
  @runtimeProperty("ModSettings.step", "5")
  public let freeLookMaxDownArmed: Float = 60.0;

  @runtimeProperty("ModSettings.mod", "Natural First Person")
  @runtimeProperty("ModSettings.category", "Free look")
  @runtimeProperty("ModSettings.category.order", "1")
  @runtimeProperty("ModSettings.displayName", "Smoothness (seconds)")
  @runtimeProperty("ModSettings.description", "0 follows input directly. Higher values ease the head movement.")
  @runtimeProperty("ModSettings.min", "0.0")
  @runtimeProperty("ModSettings.max", "0.5")
  @runtimeProperty("ModSettings.step", "0.01")
  public let freeLookSmoothing: Float = 0.0;

  @runtimeProperty("ModSettings.mod", "Natural First Person")
  @runtimeProperty("ModSettings.category", "Free look")
  @runtimeProperty("ModSettings.category.order", "1")
  @runtimeProperty("ModSettings.displayName", "Return time (seconds)")
  @runtimeProperty("ModSettings.description", "How long the head takes to return after releasing the key. 0 snaps back.")
  @runtimeProperty("ModSettings.min", "0.0")
  @runtimeProperty("ModSettings.max", "1.0")
  @runtimeProperty("ModSettings.step", "0.01")
  public let freeLookReturnTime: Float = 0.06;

  @runtimeProperty("ModSettings.mod", "Natural First Person")
  @runtimeProperty("ModSettings.category", "Keys")
  @runtimeProperty("ModSettings.category.order", "2")
  @runtimeProperty("ModSettings.displayName", "Free look (hold)")
  @runtimeProperty("ModSettings.description", "Requires Input Loader. Only active while free look is enabled.")
  public let naturalFirstPersonFreeLook: EInputKey = EInputKey.IK_Mouse4;

  @runtimeProperty("ModSettings.mod", "Natural First Person")
  @runtimeProperty("ModSettings.category", "Keys")
  @runtimeProperty("ModSettings.category.order", "2")
  @runtimeProperty("ModSettings.displayName", "Toggle mod")
  @runtimeProperty("ModSettings.description", "Requires Input Loader. Turns the mod off and on until the game is restarted.")
  public let naturalFirstPersonToggle: EInputKey = EInputKey.IK_Delete;

  @runtimeProperty("ModSettings.mod", "Natural First Person")
  @runtimeProperty("ModSettings.category", "Debug")
  @runtimeProperty("ModSettings.category.order", "4")
  @runtimeProperty("ModSettings.displayName", "Debug HUD")
  @runtimeProperty("ModSettings.description", "Shows the internal state on screen. Requires Codeware.")
  public let debugHud: Bool = false;

  @runtimeProperty("ModSettings.mod", "Natural First Person")
  @runtimeProperty("ModSettings.category", "Head model")
  @runtimeProperty("ModSettings.category.order", "3")
  @runtimeProperty("ModSettings.displayName", "Eyes ahead of neck (meters)")
  @runtimeProperty("ModSettings.description", "How far the eyes sit in front of the neck pivot.")
  @runtimeProperty("ModSettings.min", "0.0")
  @runtimeProperty("ModSettings.max", "0.20")
  @runtimeProperty("ModSettings.step", "0.005")
  public let headEyeAhead: Float = 0.10;

  @runtimeProperty("ModSettings.mod", "Natural First Person")
  @runtimeProperty("ModSettings.category", "Head model")
  @runtimeProperty("ModSettings.category.order", "3")
  @runtimeProperty("ModSettings.displayName", "Eyes above neck (meters)")
  @runtimeProperty("ModSettings.description", "How far the eyes sit above the neck pivot.")
  @runtimeProperty("ModSettings.min", "-0.10")
  @runtimeProperty("ModSettings.max", "0.20")
  @runtimeProperty("ModSettings.step", "0.005")
  public let headEyeAbove: Float = 0.07;

  @runtimeProperty("ModSettings.mod", "Natural First Person")
  @runtimeProperty("ModSettings.category", "Head model")
  @runtimeProperty("ModSettings.category.order", "3")
  @runtimeProperty("ModSettings.displayName", "Head share of looking down")
  @runtimeProperty("ModSettings.description", "Share of the downward look done by nodding the head. The rest is done by the eyes.")
  @runtimeProperty("ModSettings.min", "0.0")
  @runtimeProperty("ModSettings.max", "1.0")
  @runtimeProperty("ModSettings.step", "0.05")
  public let headNodShare: Float = 0.65;

  @runtimeProperty("ModSettings.mod", "Natural First Person")
  @runtimeProperty("ModSettings.category", "Head model")
  @runtimeProperty("ModSettings.category.order", "3")
  @runtimeProperty("ModSettings.displayName", "Chin tuck (meters)")
  @runtimeProperty("ModSettings.description", "How far the head pulls back when looking all the way down.")
  @runtimeProperty("ModSettings.min", "0.0")
  @runtimeProperty("ModSettings.max", "0.25")
  @runtimeProperty("ModSettings.step", "0.005")
  public let headChinTuck: Float = 0.02;

  @runtimeProperty("ModSettings.mod", "Natural First Person")
  @runtimeProperty("ModSettings.category", "Head model")
  @runtimeProperty("ModSettings.category.order", "3")
  @runtimeProperty("ModSettings.displayName", "Chin tuck while running (meters)")
  @runtimeProperty("ModSettings.description", "Chin tuck used while running. Lower values keep the view further forward and avoid clipping into the body.")
  @runtimeProperty("ModSettings.min", "0.0")
  @runtimeProperty("ModSettings.max", "0.25")
  @runtimeProperty("ModSettings.step", "0.005")
  public let headRunChinTuck: Float = 0.0;

  @runtimeProperty("ModSettings.mod", "Natural First Person")
  @runtimeProperty("ModSettings.category", "Head model")
  @runtimeProperty("ModSettings.category.order", "3")
  @runtimeProperty("ModSettings.displayName", "Look reach (degrees)")
  @runtimeProperty("ModSettings.description", "Extra downward view in the lower half of the look-down range.")
  @runtimeProperty("ModSettings.min", "0.0")
  @runtimeProperty("ModSettings.max", "25.0")
  @runtimeProperty("ModSettings.step", "0.5")
  public let headLookReach: Float = 8.0;

  @runtimeProperty("ModSettings.mod", "Natural First Person")
  @runtimeProperty("ModSettings.category", "Head model")
  @runtimeProperty("ModSettings.category.order", "3")
  @runtimeProperty("ModSettings.displayName", "Crouch bend")
  @runtimeProperty("ModSettings.description", "Strengthens the head movement while crouching.")
  @runtimeProperty("ModSettings.min", "1.0")
  @runtimeProperty("ModSettings.max", "2.0")
  @runtimeProperty("ModSettings.step", "0.05")
  public let headCrouchBend: Float = 1.25;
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
