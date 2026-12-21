module NaturalFirstPerson

@if(ModuleExists("Codeware"))
import Codeware.UI.ScreenHelper

public class NaturalDebugRows {
  public let labels: array<String>;
  public let values: array<String>;

  public func Add(label: String, value: String) -> Void {
    ArrayPush(this.labels, label);
    ArrayPush(this.values, value);
  }

  public func List(label: String, items: array<String>) -> Void {
    if ArraySize(items) == 0 {
      this.Add(label, "-");
      return;
    }
    let text = items[0];
    let index = 1;
    while index < ArraySize(items) {
      text += ", " + items[index];
      index += 1;
    }
    this.Add(label, text);
  }

  public static func Angle(value: Float) -> String {
    return FloatToStringPrec(value, 1) + "°";
  }
}

public class NaturalDebug {
  private let hud: ref<NaturalDebugHud>;
  private let tickRate: Float;
  private let windowTicks: Int32;
  private let windowStart: Float;
  private let lastRefresh: Float;
  private let cameraInputs: Int32;
  private let events: array<String>;

  private static func EventCount() -> Int32 = 4;

  public static func Create() -> ref<NaturalDebug> {
    let debug = new NaturalDebug();
    debug.hud = new NaturalDebugHud();
    return debug;
  }

  public func OnTick(now: Float) -> Void {
    this.windowTicks += 1;
    if now - this.windowStart >= 1.0 {
      this.tickRate = Cast<Float>(this.windowTicks) / (now - this.windowStart);
      this.windowTicks = 0;
      this.windowStart = now;
    }
  }

  public func OnCameraInput() -> Void {
    this.cameraInputs += 1;
  }

  public func ResetCameraInputs() -> Void {
    this.cameraInputs = 0;
  }

  public func Event(text: String) -> Void {
    ArrayInsert(this.events, 0, text);
    if ArraySize(this.events) > NaturalDebug.EventCount() {
      ArrayResize(this.events, NaturalDebug.EventCount());
    }
  }

  public func ShouldRefresh(now: Float) -> Bool {
    if AbsF(now - this.lastRefresh) < 0.1 {
      return false;
    }
    this.lastRefresh = now;
    return true;
  }

  public func CameraInputs() -> Int32 {
    return this.cameraInputs;
  }

  public func AddTiming(rows: ref<NaturalDebugRows>) -> Void {
    rows.Add("Timing", FloatToStringPrec(this.tickRate, 1) + " ticks per second");
    rows.List("Last events", this.events);
  }

  public func Show(rows: ref<NaturalDebugRows>) -> Void {
    this.hud.Show(rows);
  }

  public func Hide() -> Void {
    this.hud.Hide();
  }
}

@if(ModuleExists("Codeware"))
public class NaturalDebugHud {
  private let window: wref<inkCompoundWidget>;
  private let root: ref<inkCanvas>;
  private let background: ref<inkRectangle>;
  private let content: ref<inkHorizontalPanel>;
  private let labelColumn: ref<inkVerticalPanel>;
  private let valueColumn: ref<inkVerticalPanel>;
  private let labels: array<ref<inkText>>;
  private let values: array<ref<inkText>>;
  private let scale: Float;

  public func Show(rows: ref<NaturalDebugRows>) -> Void {
    if !this.Attach() {
      return;
    }
    this.root.SetVisible(true);
    let count = ArraySize(rows.labels);
    while ArraySize(this.labels) < count {
      ArrayPush(this.labels, this.NewText(this.labelColumn, HDRColor(0.85, 0.85, 0.85, 1.0)));
      ArrayPush(this.values, this.NewText(this.valueColumn, HDRColor(0.286, 0.902, 0.949, 1.0)));
    }
    let index = 0;
    while index < ArraySize(this.labels) {
      let visible = index < count;
      this.labels[index].SetVisible(visible);
      this.values[index].SetVisible(visible);
      if visible {
        this.SetText(this.labels[index], rows.labels[index]);
        this.SetText(this.values[index], rows.values[index]);
      }
      index += 1;
    }
    let size = this.content.GetDesiredSize();
    let current = this.background.GetSize();
    if AbsF(current.X - size.X) >= 0.5 || AbsF(current.Y - size.Y) >= 0.5 {
      this.background.SetSize(size);
    }
  }

  public func Hide() -> Void {
    if IsDefined(this.root) {
      this.root.SetVisible(false);
    }
  }

  private func Attach() -> Bool {
    if IsDefined(this.window) && IsDefined(this.root) {
      return true;
    }
    let layer = GameInstance.GetInkSystem().GetLayer(n"inkHUDLayer");
    if !IsDefined(layer) {
      return false;
    }
    let window = layer.GetVirtualWindow();
    if !IsDefined(window) {
      return false;
    }

    let screen = ScreenHelper.GetScreenSize(GetGameInstance());
    this.scale = screen.X > 0.0 && screen.Y > 0.0 ? MinF(screen.X / 3840.0, screen.Y / 2160.0) : 1.0;
    let margin = 24.0 * this.scale;
    let padding = 16.0 * this.scale;

    let root = new inkCanvas();
    root.SetName(n"NaturalFirstPersonDebug");
    root.SetAnchor(inkEAnchor.Fill);

    let background = new inkRectangle();
    background.SetAnchor(inkEAnchor.CenterLeft);
    background.SetAnchorPoint(Vector2(0.0, 0.5));
    background.SetMargin(inkMargin(margin, 0.0, 0.0, 0.0));
    background.SetTintColor(HDRColor(0.0, 0.0, 0.0, 1.0));
    background.SetOpacity(0.38);
    background.Reparent(root);

    let content = new inkHorizontalPanel();
    content.SetAnchor(inkEAnchor.CenterLeft);
    content.SetAnchorPoint(Vector2(0.0, 0.5));
    content.SetMargin(inkMargin(margin, 0.0, 0.0, 0.0));
    content.SetFitToContent(true);
    content.Reparent(root);

    let columns = new inkHorizontalPanel();
    columns.SetMargin(inkMargin(padding, padding, padding, padding));
    columns.SetFitToContent(true);
    columns.Reparent(content);

    let labelColumn = new inkVerticalPanel();
    labelColumn.SetFitToContent(true);
    labelColumn.Reparent(columns);

    let valueColumn = new inkVerticalPanel();
    valueColumn.SetMargin(inkMargin(32.0 * this.scale, 0.0, 0.0, 0.0));
    valueColumn.SetFitToContent(true);
    valueColumn.Reparent(columns);

    root.Reparent(window);
    this.window = window;
    this.root = root;
    this.background = background;
    this.content = content;
    this.labelColumn = labelColumn;
    this.valueColumn = valueColumn;
    ArrayClear(this.labels);
    ArrayClear(this.values);
    return true;
  }

  private func NewText(parent: ref<inkCompoundWidget>, color: HDRColor) -> ref<inkText> {
    let text = new inkText();
    text.SetFontFamily("base\\gameplay\\gui\\fonts\\raj\\raj.inkfontfamily");
    text.SetFontStyle(n"Medium");
    text.SetFontSize(Cast<Int32>(MaxF(1.0, 30.0 * this.scale) + 0.5));
    text.SetTintColor(color);
    text.SetFitToContent(true);
    text.SetAffectsLayoutWhenHidden(false);
    text.Reparent(parent);
    return text;
  }

  private func SetText(widget: ref<inkText>, text: String) -> Void {
    if NotEquals(widget.GetText(), text) {
      widget.SetText(text);
    }
  }
}

@if(!ModuleExists("Codeware"))
public class NaturalDebugHud {
  public func Show(rows: ref<NaturalDebugRows>) -> Void {}

  public func Hide() -> Void {}
}
