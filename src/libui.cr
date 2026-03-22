@[Link("ui")]

lib LibUI
  alias UInt      = LibC::UInt
  alias ULong     = LibC::ULong
  alias Int       = LibC::Int
  alias Double    = LibC::Double
  alias ULongLong = LibC::ULongLong
  alias Char      = LibC::Char

  enum ForEach : UInt
    Continue = 0
    Stop = 1
  end

  struct InitOptions
    size : ULong
  end

  fun init = uiInit(InitOptions*) : Char*
  fun uninit = uiUninit() : Void
  fun free_init_error = uiFreeInitError(Char*) : Void
  fun main = uiMain() : Void
  fun main_steps = uiMainSteps() : Void
  fun main_step = uiMainStep(Int) : Bool
  fun quit = uiQuit() : Void
  fun queue_main = uiQueueMain((Void*) -> Void*, Void*) : Void
  fun timer = uiTimer(Int, (Void*) -> Int*, Void*) : Void
  fun on_should_quit = uiOnShouldQuit((Void*) -> Bool, Void*) : Void
  fun free_text = uiFreeText(Char*) : Void

  struct Control
    signature : UInt
    os_signature : UInt
    type_signature : UInt
    destroy : (Control*) -> Void*
    handle : (Control*) -> ULong*
    parent : (Control*) -> Control**
    set_parent : (Control*, Control*) -> Void*
    toplevel : (Control*) -> Int*
    visible : (Control*) -> Int*
    show : (Control*) -> Void*
    hide : (Control*) -> Void*
    enabled : (Control*) -> Int*
    enable : (Control*) -> Void*
    disable : (Control*) -> Void*
  end

  fun control_destroy = uiControlDestroy(Control*) : Void
  fun control_handle = uiControlHandle(Control*) : ULong
  fun control_parent = uiControlParent(Control*) : Control*
  fun control_set_parent = uiControlSetParent(Control*, Control*) : Void
  fun control_toplevel = uiControlToplevel(Control*) : Bool
  fun control_visible = uiControlVisible(Control*) : Bool
  fun control_show = uiControlShow(Control*) : Void
  fun control_hide = uiControlHide(Control*) : Void
  fun control_enabled = uiControlEnabled(Control*) : Bool
  fun control_enable = uiControlEnable(Control*) : Void
  fun control_disable = uiControlDisable(Control*) : Void
  fun alloc_control = uiAllocControl(ULong, UInt, UInt, Char*) : Control*
  fun free_control = uiFreeControl(Control*) : Void
  fun control_verify_set_parent = uiControlVerifySetParent(Control*, Control*) : Void
  fun control_enabled_to_user = uiControlEnabledToUser(Control*) : Int
  fun user_bug_cannot_set_parent_on_toplevel = uiUserBugCannotSetParentOnToplevel(Char*) : Void

  type Window = Void

  fun window_title = uiWindowTitle(Window*) : Char*
  fun window_set_title = uiWindowSetTitle(window : Window*, title : Char*) : Void
  fun window_position = uiWindowPosition(window : Window*, x : Int*, y : Int*) : Void
  fun window_set_position = uiWindowSetPosition(Window*, x : Int, y : Int) : Void
  fun window_on_position_changed = uiWindowOnPositionChanged(Window*, (Window*, Void*) -> Bool, Void*) : Void
  fun window_content_size = uiWindowContentSize(Window*, Int*, Int*) : Void
  fun window_set_content_size = uiWindowSetContentSize(Window*, Int, Int) : Void
  fun window_fullscreen = uiWindowFullscreen(Window*) : Int
  fun window_set_fullscreen = uiWindowSetFullscreen(Window*, Int) : Void
  fun window_on_content_size_changed = uiWindowOnContentSizeChanged(Window*, (Window*, Void*) -> Bool, Void*) : Void
  fun window_on_closing = uiWindowOnClosing(Window*, (Window*, Void*) -> Bool, Void*) : Void
  fun window_on_focus_changed = uiWindowOnFocusChanged(Window*, (Window*, Void*) -> Bool, Void*) : Void
  fun window_focused = uiWindowFocused(Window*) : Bool
  fun window_borderless = uiWindowBorderless(Window*) : Bool
  fun window_set_borderless = uiWindowSetBorderless(Window*, Bool) : Void
  fun window_set_child = uiWindowSetChild(Window*, Control*) : Void
  fun window_margined = uiWindowMargined(Window*) : Bool
  fun window_set_margined = uiWindowSetMargined(Window*, Bool) : Void
  fun window_resizeable = uiWindowResizeable(Window*) : Bool
  fun window_set_resizeable = uiWindowSetResizeable(Window*, Bool) : Void
  fun new_window = uiNewWindow(Char*, Int, Int, Int) : Window*

  type Button = Void
  fun button_text = uiButtonText(Button*) : Char*
  fun button_set_text = uiButtonSetText(Button*, Char*) : Void
  fun button_on_clicked = uiButtonOnClicked(Button*, (Button*, Void*) -> Bool, Void*) : Void
  fun new_button = uiNewButton(Char*) : Button*

  type Box = Void
  fun box_append = uiBoxAppend(Box*, Control*, Bool) : Void
  fun box_num_children = uiBoxNumChildren(Box*) : Int
  fun box_delete = uiBoxDelete(Box*, Int) : Void
  fun box_padded = uiBoxPadded(Box*) : Bool
  fun box_set_padded = uiBoxSetPadded(Box*, Bool) : Void
  fun new_horizontal_box = uiNewHorizontalBox() : Box*
  fun new_vertical_box = uiNewVerticalBox() : Box*

  type Checkbox = Void
  fun checkbox_text = uiCheckboxText(Checkbox*) : Char*
  fun checkbox_set_text = uiCheckboxSetText(Checkbox*, Char*) : Void
  fun checkbox_on_toggled = uiCheckboxOnToggled(Checkbox*, (Checkbox*, Void*) -> Bool, Void*) : Void
  fun checkbox_checked = uiCheckboxChecked(Checkbox*) : Bool
  fun checkbox_set_checked = uiCheckboxSetChecked(Checkbox*, Bool) : Void
  fun new_checkbox = uiNewCheckbox(Char*) : Checkbox*

  type Entry = Void
  fun entry_text = uiEntryText(Entry*) : Char*
  fun entry_set_text = uiEntrySetText(Entry*, Char*) : Void
  fun entry_on_changed = uiEntryOnChanged(Entry*, (Entry*, Void*) -> Bool, Void*) : Void
  fun entry_read_only = uiEntryReadOnly(Entry*) : Bool
  fun entry_set_read_only = uiEntrySetReadOnly(Entry*, Bool) : Void
  fun new_entry = uiNewEntry() : Entry*
  fun new_password_entry = uiNewPasswordEntry() : Entry*
  fun new_search_entry = uiNewSearchEntry() : Entry*

  type Label = Void
  fun label_text = uiLabelText(Label*) : Char*
  fun label_set_text = uiLabelSetText(Label*, Char*) : Void
  fun new_label = uiNewLabel(Char*) : Label*

  type Tab = Void
  fun tab_selected = uiTabSelected(Tab*) : Bool
  fun tab_set_selected = uiTabSetSelected(Tab*, Int) : Void
  fun tab_on_selected = uiTabOnSelected(Tab*, (Tab*, Void*) -> Bool, Void*) : Void
  fun tab_append = uiTabAppend(Tab*, Char*, Control*) : Void
  fun tab_insert_at = uiTabInsertAt(Tab*, Char*, Int, Control*) : Void
  fun tab_delete = uiTabDelete(Tab*, Int) : Void
  fun tab_num_pages = uiTabNumPages(Tab*) : Int
  fun tab_margined = uiTabMargined(Tab*, Int) : Bool
  fun tab_set_margined = uiTabSetMargined(Tab*, Int, Bool) : Void
  fun new_tab = uiNewTab() : Tab*

  type Group = Void
  fun group_title = uiGroupTitle(Group*) : Char*
  fun group_set_title = uiGroupSetTitle(Group*, Char*) : Void
  fun group_set_child = uiGroupSetChild(Group*, Control*) : Void
  fun group_margined = uiGroupMargined(Group*) : Bool
  fun group_set_margined = uiGroupSetMargined(Group*, Bool) : Void
  fun new_group = uiNewGroup(Char*) : Group*

  type Spinbox = Void
  fun spinbox_value = uiSpinboxValue(Spinbox*) : Int
  fun spinbox_set_value = uiSpinboxSetValue(Spinbox*, Int) : Void
  fun spinbox_on_changed = uiSpinboxOnChanged(Spinbox*, (Spinbox*, Void*) -> Bool, Void*) : Void
  fun new_spinbox = uiNewSpinbox(Int, Int) : Spinbox*

  type Slider = Void
  fun slider_value = uiSliderValue(Slider*) : Int
  fun slider_set_value = uiSliderSetValue(Slider*, Int) : Void
  fun slider_has_tool_tip = uiSliderHasToolTip(Slider*) : Bool
  fun slider_set_has_tool_tip = uiSliderSetHasToolTip(Slider*, Bool) : Void
  fun slider_on_changed = uiSliderOnChanged(Slider*, (Slider*, Void*) -> Bool, Void*) : Void
  fun slider_on_released = uiSliderOnReleased(Slider*, (Slider*, Void*) -> Bool, Void*) : Void
  fun slider_set_range = uiSliderSetRange(Slider*, Int, Int) : Void
  fun new_slider = uiNewSlider(Int, Int) : Slider*

  type ProgressBar = Void
  fun progress_bar_value = uiProgressBarValue(ProgressBar*) : Int
  fun progress_bar_set_value = uiProgressBarSetValue(ProgressBar*, Int) : Void
  fun new_progress_bar = uiNewProgressBar() : ProgressBar*

  type Separator = Void
  fun new_horizontal_separator = uiNewHorizontalSeparator() : Separator*
  fun new_vertical_separator = uiNewVerticalSeparator() : Separator*

  type Combobox = Void
  fun combobox_append = uiComboboxAppend(Combobox*, Char*) : Void
  fun combobox_insert_at = uiComboboxInsertAt(Combobox*, Int, Char*) : Void
  fun combobox_delete = uiComboboxDelete(Combobox*, Int) : Void
  fun combobox_clear = uiComboboxClear(Combobox*) : Void
  fun combobox_num_items = uiComboboxNumItems(Combobox*) : Int
  fun combobox_selected = uiComboboxSelected(Combobox*) : Bool
  fun combobox_set_selected = uiComboboxSetSelected(Combobox*, Bool) : Void
  fun combobox_on_selected = uiComboboxOnSelected(Combobox*, (Combobox*, Void*) -> Bool, Void*) : Void
  fun new_combobox = uiNewCombobox() : Combobox*

  type EditableCombobox = Void
  fun editable_combobox_append = uiEditableComboboxAppend(EditableCombobox*, Char*) : Void
  fun editable_combobox_text = uiEditableComboboxText(EditableCombobox*) : Char*
  fun editable_combobox_set_text = uiEditableComboboxSetText(EditableCombobox*, Char*) : Void
  fun editable_combobox_on_changed = uiEditableComboboxOnChanged(EditableCombobox*, (EditableCombobox*, Void*) -> Bool, Void*) : Void
  fun new_editable_combobox = uiNewEditableCombobox() : EditableCombobox*

  type RadioButtons = Void
  fun radio_buttons_append = uiRadioButtonsAppend(RadioButtons*, Char*) : Void
  fun radio_buttons_selected = uiRadioButtonsSelected(RadioButtons*) : Int
  fun radio_buttons_set_selected = uiRadioButtonsSetSelected(RadioButtons*, Int) : Void
  fun radio_buttons_on_selected = uiRadioButtonsOnSelected(RadioButtons*, (RadioButtons*, Void*) -> Bool, Void*) : Void
  fun new_radio_buttons = uiNewRadioButtons() : RadioButtons*

  type Tm = Void
  type DateTimePicker = Void
  fun date_time_picker_time = uiDateTimePickerTime(DateTimePicker*, Tm*) : Void
  fun date_time_picker_set_time = uiDateTimePickerSetTime(DateTimePicker*, Tm*) : Void
  fun date_time_picker_on_changed = uiDateTimePickerOnChanged(DateTimePicker*, (DateTimePicker*, Void*) -> Bool, Void*) : Void
  fun new_date_time_picker = uiNewDateTimePicker() : DateTimePicker*
  fun new_date_picker = uiNewDatePicker() : DateTimePicker*
  fun new_time_picker = uiNewTimePicker() : DateTimePicker*

  type MultilineEntry = Void
  fun multiline_entry_text = uiMultilineEntryText(MultilineEntry*) : Char*
  fun multiline_entry_set_text = uiMultilineEntrySetText(MultilineEntry*, Char*) : Void
  fun multiline_entry_append = uiMultilineEntryAppend(MultilineEntry*, Char*) : Void
  fun multiline_entry_on_changed = uiMultilineEntryOnChanged(MultilineEntry*, (MultilineEntry*, Void*) -> Bool, Void*) : Void
  fun multiline_entry_read_only = uiMultilineEntryReadOnly(MultilineEntry*) : Bool
  fun multiline_entry_set_read_only = uiMultilineEntrySetReadOnly(MultilineEntry*, Bool) : Void
  fun new_multiline_entry = uiNewMultilineEntry() : MultilineEntry*
  fun new_non_wrapping_multiline_entry = uiNewNonWrappingMultilineEntry() : MultilineEntry*

  type MenuItem = Void
  fun menu_item_enable = uiMenuItemEnable(MenuItem*) : Void
  fun menu_item_disable = uiMenuItemDisable(MenuItem*) : Void
  fun menu_item_on_clicked = uiMenuItemOnClicked(MenuItem*, (MenuItem*, Window*, Void*) -> Bool, Void*) : Void
  fun menu_item_checked = uiMenuItemChecked(MenuItem*) : Bool
  fun menu_item_set_checked = uiMenuItemSetChecked(MenuItem*, Bool) : Void

  type Menu = Void
  fun menu_append_item = uiMenuAppendItem(Menu*, Char*) : MenuItem*
  fun menu_append_check_item = uiMenuAppendCheckItem(Menu*, Char*) : MenuItem*
  fun menu_append_quit_item = uiMenuAppendQuitItem(Menu*) : MenuItem*
  fun menu_append_preferences_item = uiMenuAppendPreferencesItem(Menu*) : MenuItem*
  fun menu_append_about_item = uiMenuAppendAboutItem(Menu*) : MenuItem*
  fun menu_append_separator = uiMenuAppendSeparator(Menu*) : Void
  fun new_menu = uiNewMenu(Char*) : Menu*

  fun open_file = uiOpenFile(Window*) : Char*
  fun open_folder = uiOpenFolder(Window*) : Char*
  fun save_file = uiSaveFile(Window*) : Char*
  fun msg_box = uiMsgBox(parent : Window*, title : Char*, description : Char*) : Void
  fun msg_box_error = uiMsgBoxError(Window*, Char*, Char*) : Void

  type Area = Void
  type DrawContext = Void

  struct AreaHandler
    draw          : (AreaHandler*, Area*, AreaDrawParams*) -> Void*
    mouse_event   : (AreaHandler*, Area*, AreaMouseEvent*) -> Void*
    mouse_crossed : (AreaHandler*, Area*, Int) -> Void*
    drag_broken   : (AreaHandler*, Area*) -> Void*
    key_event     : (AreaHandler*, Area*, AreaKeyEvent*) -> Int*
  end

  enum WindowResizeEdge : UInt
    Left = 0
    Top = 1
    Right = 2
    Bottom = 3
    TopLeft = 4
    TopRight = 5
    BottomLeft = 6
    BottomRight = 7
  end

  fun area_set_size = uiAreaSetSize(Area*, Int, Int) : Void
  fun area_queue_redraw_all = uiAreaQueueRedrawAll(Area*) : Void
  fun area_scroll_to = uiAreaScrollTo(Area*, Double, Double, Double, Double) : Void
  fun area_begin_user_window_move = uiAreaBeginUserWindowMove(Area*) : Void
  fun area_begin_user_window_resize = uiAreaBeginUserWindowResize(Area*, UInt) : Void
  fun new_area = uiNewArea(AreaHandler*) : Area*
  fun new_scrolling_area = uiNewScrollingArea(AreaHandler*, Int, Int) : Area*

  struct AreaDrawParams
    context : DrawContext*
    area_width : Double
    area_height : Double
    clip_x : Double
    clip_y : Double
    clip_width : Double
    clip_height : Double
  end

  type DrawPath = Void

  enum DrawBrushType : UInt
    Solid = 0
    LinearGradient = 1
    RadialGradient = 2
    Image = 3
  end

  enum DrawLineCap : UInt
    Flat = 0
    Round = 1
    Square = 2
  end

  enum DrawLineJoin : UInt
    Miter = 0
    Round = 1
    Bevel = 2
  end

  enum DrawFillMode : UInt
    Winding = 0
    Alternate = 1
  end

  struct DrawMatrix
    m11 : Double
    m12 : Double
    m21 : Double
    m22 : Double
    m31 : Double
    m32 : Double
  end

  struct DrawBrush
    type : UInt
    r : Double
    g : Double
    b : Double
    a : Double
    x0 : Double
    y0 : Double
    x1 : Double
    y1 : Double
    outer_radius : Double
    stops : DrawBrushGradientStop*
    num_stops : ULong
  end

  struct DrawBrushGradientStop
    pos : Double
    r : Double
    g : Double
    b : Double
    a : Double
  end

  struct DrawStrokeParams
    cap : UInt
    join : UInt
    thickness : Double
    miter_limit : Double
    dashes : Double*
    num_dashes : ULong
    dash_phase : Double
  end

  fun draw_new_path = uiDrawNewPath(UInt) : DrawPath*
  fun draw_free_path = uiDrawFreePath(DrawPath*) : Void
  fun draw_path_new_figure = uiDrawPathNewFigure(DrawPath*, Double, Double) : Void
  fun draw_path_new_figure_with_arc = uiDrawPathNewFigureWithArc(DrawPath*, Double, Double, Double, Double, Double, Int) : Void
  fun draw_path_line_to = uiDrawPathLineTo(DrawPath*, Double, Double) : Void
  fun draw_path_arc_to = uiDrawPathArcTo(DrawPath*, Double, Double, Double, Double, Double, Int) : Void
  fun draw_path_bezier_to = uiDrawPathBezierTo(DrawPath*, Double, Double, Double, Double, Double, Double) : Void
  fun draw_path_close_figure = uiDrawPathCloseFigure(DrawPath*) : Void
  fun draw_path_add_rectangle = uiDrawPathAddRectangle(DrawPath*, Double, Double, Double, Double) : Void
  fun draw_path_ended = uiDrawPathEnded(DrawPath*) : Int
  fun draw_path_end = uiDrawPathEnd(DrawPath*) : Void
  fun draw_stroke = uiDrawStroke(DrawContext*, DrawPath*, DrawBrush*, DrawStrokeParams*) : Void
  fun draw_fill = uiDrawFill(DrawContext*, DrawPath*, DrawBrush*) : Void
  fun draw_matrix_set_identity = uiDrawMatrixSetIdentity(DrawMatrix*) : Void
  fun draw_matrix_translate = uiDrawMatrixTranslate(DrawMatrix*, Double, Double) : Void
  fun draw_matrix_scale = uiDrawMatrixScale(DrawMatrix*, Double, Double, Double, Double) : Void
  fun draw_matrix_rotate = uiDrawMatrixRotate(DrawMatrix*, Double, Double, Double) : Void
  fun draw_matrix_skew = uiDrawMatrixSkew(DrawMatrix*, Double, Double, Double, Double) : Void
  fun draw_matrix_multiply = uiDrawMatrixMultiply(DrawMatrix*, DrawMatrix*) : Void
  fun draw_matrix_invertible = uiDrawMatrixInvertible(DrawMatrix*) : Int
  fun draw_matrix_invert = uiDrawMatrixInvert(DrawMatrix*) : Int
  fun draw_matrix_transform_point = uiDrawMatrixTransformPoint(DrawMatrix*, Double*, Double*) : Void
  fun draw_matrix_transform_size = uiDrawMatrixTransformSize(DrawMatrix*, Double*, Double*) : Void
  fun draw_transform = uiDrawTransform(DrawContext*, DrawMatrix*) : Void
  fun draw_clip = uiDrawClip(DrawContext*, DrawPath*) : Void
  fun draw_save = uiDrawSave(DrawContext*) : Void
  fun draw_restore = uiDrawRestore(DrawContext*) : Void

  type Attribute = Void
  fun free_attribute = uiFreeAttribute(Attribute*) : Void

  enum AttributeType : UInt
    Family = 0
    Size = 1
    Weight = 2
    Italic = 3
    Stretch = 4
    Color = 5
    Background = 6
    Underline = 7
    UnderlineColor = 8
    Features = 9
  end

  fun attribute_get_type = uiAttributeGetType(Attribute*) : UInt
  fun new_family_attribute = uiNewFamilyAttribute(Char*) : Attribute*
  fun attribute_family = uiAttributeFamily(Attribute*) : Char*
  fun new_size_attribute = uiNewSizeAttribute(Double) : Attribute*
  fun attribute_size = uiAttributeSize(Attribute*) : Double

  enum TextWeight : UInt
    Minimum = 0
    Thin = 100
    UltraLight = 200
    Light = 300
    Book = 350
    Normal = 400
    Medium = 500
    SemiBold = 600
    Bold = 700
    UltraBold = 800
    Heavy = 900
    UltraHeavy = 950
    Maximum = 1000
  end

  fun new_weight_attribute = uiNewWeightAttribute(UInt) : Attribute*
  fun attribute_weight = uiAttributeWeight(Attribute*) : UInt

  enum TextItalic : UInt
    Normal = 0
    Oblique = 1
    Italic = 2
  end

  fun new_italic_attribute = uiNewItalicAttribute(UInt) : Attribute*
  fun attribute_italic = uiAttributeItalic(Attribute*) : UInt

  enum TextStretch : UInt
    UltraCondensed = 0
    ExtraCondensed = 1
    Condensed = 2
    SemiCondensed = 3
    Normal = 4
    SemiExpanded = 5
    Expanded = 6
    ExtraExpanded = 7
    UltraExpanded = 8
  end

  fun new_stretch_attribute = uiNewStretchAttribute(UInt) : Attribute*
  fun attribute_stretch = uiAttributeStretch(Attribute*) : UInt
  fun new_color_attribute = uiNewColorAttribute(Double, Double, Double, Double) : Attribute*
  fun attribute_color = uiAttributeColor(Attribute*, Double*, Double*, Double*, Double*) : Void
  fun new_background_attribute = uiNewBackgroundAttribute(Double, Double, Double, Double) : Attribute*

  enum Underline : UInt
    None = 0
    Single = 1
    Double = 2
    Suggestion = 3
  end

  fun new_underline_attribute = uiNewUnderlineAttribute(UInt) : Attribute*
  fun attribute_underline = uiAttributeUnderline(Attribute*) : UInt

  enum UnderlineColor : UInt
    Custom = 0
    Spelling = 1
    Grammar = 2
    Auxiliary = 3
  end

  fun new_underline_color_attribute = uiNewUnderlineColorAttribute(UInt, Double, Double, Double, Double) : Attribute*
  fun attribute_underline_color = uiAttributeUnderlineColor(Attribute*, UInt*, Double*, Double*, Double*, Double*) : Void

  type OpenTypeFeatures = Void
  alias OpenTypeFeaturesForEachFunc = (OpenTypeFeatures*, Char, Char, Char, Char, UInt, Void*) -> UInt
  fun new_open_type_features = uiNewOpenTypeFeatures() : OpenTypeFeatures*
  fun free_open_type_features = uiFreeOpenTypeFeatures(OpenTypeFeatures*) : Void
  fun open_type_features_clone = uiOpenTypeFeaturesClone(OpenTypeFeatures*) : OpenTypeFeatures*
  fun open_type_features_add = uiOpenTypeFeaturesAdd(OpenTypeFeatures*, Char, Char, Char, Char, UInt) : Void
  fun open_type_features_remove = uiOpenTypeFeaturesRemove(OpenTypeFeatures*, Char, Char, Char, Char) : Void
  fun open_type_features_get = uiOpenTypeFeaturesGet(OpenTypeFeatures*, Char, Char, Char, Char, UInt*) : Int
  fun open_type_features_for_each = uiOpenTypeFeaturesForEach(OpenTypeFeatures*, OpenTypeFeaturesForEachFunc, Void*) : Void
  fun new_features_attribute = uiNewFeaturesAttribute(OpenTypeFeatures*) : Attribute*
  fun attribute_features = uiAttributeFeatures(Attribute*) : OpenTypeFeatures*

  type AttributedString = Void
  alias AttributedStringForEachAttributeFunc = (AttributedString*, Attribute*, ULong, ULong, Void*) -> UInt
  fun new_attributed_string = uiNewAttributedString(Char*) : AttributedString*
  fun free_attributed_string = uiFreeAttributedString(AttributedString*) : Void
  fun attributed_string_string = uiAttributedStringString(AttributedString*) : Char*
  fun attributed_string_len = uiAttributedStringLen(AttributedString*) : ULong
  fun attributed_string_append_unattributed = uiAttributedStringAppendUnattributed(AttributedString*, Char*) : Void
  fun attributed_string_insert_at_unattributed = uiAttributedStringInsertAtUnattributed(AttributedString*, Char*, ULong) : Void
  fun attributed_string_delete = uiAttributedStringDelete(AttributedString*, ULong, ULong) : Void
  fun attributed_string_set_attribute = uiAttributedStringSetAttribute(AttributedString*, Attribute*, ULong, ULong) : Void
  fun attributed_string_for_each_attribute = uiAttributedStringForEachAttribute(AttributedString*, AttributedStringForEachAttributeFunc, Void*) : Void
  fun attributed_string_num_graphemes = uiAttributedStringNumGraphemes(AttributedString*) : ULong
  fun attributed_string_byte_index_to_grapheme = uiAttributedStringByteIndexToGrapheme(AttributedString*, ULong) : ULong
  fun attributed_string_grapheme_to_byte_index = uiAttributedStringGraphemeToByteIndex(AttributedString*, ULong) : ULong

  struct FontDescriptor
    family : Char*
    size : Double
    weight : UInt
    italic : UInt
    stretch : UInt
  end

  fun load_control_font = uiLoadControlFont(FontDescriptor*) : Void
  fun free_font_descriptor = uiFreeFontDescriptor(FontDescriptor*) : Void

  type DrawTextLayout = Void

  enum DrawTextAlign : UInt
    Left = 0
    Center = 1
    Right = 2
  end

  struct DrawTextLayoutParams
    string : AttributedString*
    default_font : FontDescriptor*
    width : Double
    align : UInt
  end

  fun draw_new_text_layout = uiDrawNewTextLayout(DrawTextLayoutParams*) : DrawTextLayout*
  fun draw_free_text_layout = uiDrawFreeTextLayout(DrawTextLayout*) : Void
  fun draw_text = uiDrawText(DrawContext*, DrawTextLayout*, Double, Double) : Void
  fun draw_text_layout_extents = uiDrawTextLayoutExtents(DrawTextLayout*, Double*, Double*) : Void

  type FontButton = Void
  fun font_button_font = uiFontButtonFont(FontButton*, FontDescriptor*) : Void
  fun font_button_on_changed = uiFontButtonOnChanged(FontButton*, (FontButton*, Void*) -> Bool, Void*) : Void
  fun new_font_button = uiNewFontButton() : FontButton*
  fun free_font_button_font = uiFreeFontButtonFont(FontDescriptor*) : Void

  enum Modifiers : UInt
    Ctrl = 1
    Alt = 2
    Shift = 4
    Super = 8
  end

  struct AreaMouseEvent
    x : Double
    y : Double
    area_width : Double
    area_height : Double
    down : Int
    up : Int
    count : Int
    modifiers : UInt
    held1_to64 : ULongLong
  end

  enum ExtKey : UInt
    Escape = 1
    Insert = 2
    Delete = 3
    Home = 4
    End = 5
    PageUp = 6
    PageDown = 7
    Up = 8
    Down = 9
    Left = 10
    Right = 11
    F1 = 12
    F2 = 13
    F3 = 14
    F4 = 15
    F5 = 16
    F6 = 17
    F7 = 18
    F8 = 19
    F9 = 20
    F10 = 21
    F11 = 22
    F12 = 23
    N0 = 24
    N1 = 25
    N2 = 26
    N3 = 27
    N4 = 28
    N5 = 29
    N6 = 30
    N7 = 31
    N8 = 32
    N9 = 33
    NDot = 34
    NEnter = 35
    NAdd = 36
    NSubtract = 37
    NMultiply = 38
    NDivide = 39
  end

  struct AreaKeyEvent
    key : Char
    ext_key : UInt
    modifier : UInt
    modifiers : UInt
    up : Int
  end

  type ColorButton = Void
  fun color_button_color = uiColorButtonColor(ColorButton*, Double*, Double*, Double*, Double*) : Void
  fun color_button_set_color = uiColorButtonSetColor(ColorButton*, Double, Double, Double, Double) : Void
  fun color_button_on_changed = uiColorButtonOnChanged(ColorButton*, (ColorButton*, Void*) -> Bool, Void*) : Void
  fun new_color_button = uiNewColorButton() : ColorButton*

  type Form = Void
  fun form_append = uiFormAppend(Form*, Char*, Control*, Bool) : Void
  fun form_num_children = uiFormNumChildren(Form*) : Int
  fun form_delete = uiFormDelete(Form*, Int) : Void
  fun form_padded = uiFormPadded(Form*) : Bool
  fun form_set_padded = uiFormSetPadded(Form*, Bool) : Void
  fun new_form = uiNewForm() : Form*

  enum Align : UInt
    Fill = 0
    Start = 1
    Center = 2
    End = 3
  end

  enum At : UInt
    Leading = 0
    Top = 1
    Trailing = 2
    Bottom = 3
  end

  type Grid = Void
  fun grid_append = uiGridAppend(Grid*, Control*, Int, Int, Int, Int, Bool, Align, Bool, Align) : Void
  fun grid_insert_at = uiGridInsertAt(Grid*, Control*, Control*, UInt, Int, Int, Int, UInt, Int, UInt) : Void
  fun grid_padded = uiGridPadded(Grid*) : Bool
  fun grid_set_padded = uiGridSetPadded(Grid*, Bool) : Void
  fun new_grid = uiNewGrid() : Grid*

  type Image = Void
  fun new_image = uiNewImage(Double, Double) : Image*
  fun free_image = uiFreeImage(Image*) : Void
  fun image_append = uiImageAppend(Image*, Void*, Int, Int, Int) : Void

  type TableValue = Void
  fun free_table_value = uiFreeTableValue(TableValue*) : Void

  enum TableValueType : UInt
    TypeString = 0
    TypeImage = 1
    TypeInt = 2
    TypeColor = 3
  end

  fun table_value_get_type = uiTableValueGetType(TableValue*) : UInt
  fun new_table_value_string = uiNewTableValueString(Char*) : TableValue*
  fun table_value_string = uiTableValueString(TableValue*) : Char*
  fun new_table_value_image = uiNewTableValueImage(Image*) : TableValue*
  fun table_value_image = uiTableValueImage(TableValue*) : Image*
  fun new_table_value_int = uiNewTableValueInt(Int) : TableValue*
  fun table_value_int = uiTableValueInt(TableValue*) : Int
  fun new_table_value_color = uiNewTableValueColor(Double, Double, Double, Double) : TableValue*
  fun table_value_color = uiTableValueColor(TableValue*, Double*, Double*, Double*, Double*) : Void

  enum SortIndicator : UInt
    None = 0
    Ascending = 1
    Descending = 2
  end

  type TableModel = Void

  struct TableModelHandler
    num_columns : (TableModelHandler*, TableModel*) -> Int*
    column_type : (TableModelHandler*, TableModel*, Int) -> UInt*
    num_rows : (TableModelHandler*, TableModel*) -> Int*
    cell_value : (TableModelHandler*, TableModel*, Int, Int) -> TableValue**
    set_cell_value : (TableModelHandler*, TableModel*, Int, Int, TableValue*) -> Void*
  end

  fun new_table_model = uiNewTableModel(TableModelHandler*) : TableModel*
  fun free_table_model = uiFreeTableModel(TableModel*) : Void
  fun table_model_row_inserted = uiTableModelRowInserted(TableModel*, Int) : Void
  fun table_model_row_changed = uiTableModelRowChanged(TableModel*, Int) : Void
  fun table_model_row_deleted = uiTableModelRowDeleted(TableModel*, Int) : Void

  struct TableTextColumnOptionalParams
    color_model_column : Int
  end

  struct TableParams
    model : TableModel*
    row_background_color_model_column : Int
  end

  type Table = Void

  fun table_append_text_column = uiTableAppendTextColumn(Table*, Char*, Int, Int, TableTextColumnOptionalParams*) : Void
  fun table_append_image_column = uiTableAppendImageColumn(Table*, Char*, Int) : Void
  fun table_append_image_text_column = uiTableAppendImageTextColumn(Table*, Char*, Int, Int, Int, TableTextColumnOptionalParams*) : Void
  fun table_append_checkbox_column = uiTableAppendCheckboxColumn(Table*, Char*, Int, Int) : Void
  fun table_append_checkbox_text_column = uiTableAppendCheckboxTextColumn(Table*, Char*, Int, Int, Int, Int, TableTextColumnOptionalParams*) : Void
  fun table_append_progress_bar_column = uiTableAppendProgressBarColumn(Table*, Char*, Int) : Void
  fun table_append_button_column = uiTableAppendButtonColumn(Table*, Char*, Int, Int) : Void
  fun table_header_visible = uiTableHeaderVisible(Table*) : Int
  fun table_header_set_visible = uiTableHeaderSetVisible(Table*, Int) : Void
  fun new_table = uiNewTable(TableParams*) : Table*
  fun table_on_row_clicked = uiTableOnRowClicked(Table*, (Table*, Int, Void*) -> Bool, Void*) : Void
  fun table_on_row_double_clicked = uiTableOnRowDoubleClicked(Table*, (Table*, Int, Void*) -> Bool, Void*) : Void
  fun table_header_set_sort_indicator = uiTableHeaderSetSortIndicator(Table*, Int, UInt) : Void
  fun table_header_sort_indicator = uiTableHeaderSortIndicator(Table*, Int) : UInt
  fun table_header_on_clicked = uiTableHeaderOnClicked(Table*, (Table*, Int, Void*) -> Bool, Void*) : Void
  fun table_column_width = uiTableColumnWidth(Table*, Int) : Int
  fun table_column_set_width = uiTableColumnSetWidth(Table*, Int, Int) : Void

  enum TableSelectionMode : UInt
    None = 0
    ZeroOrOne = 1
    One = 2
    ZeroOrMany = 3
  end

  fun table_get_selection_mode = uiTableGetSelectionMode(Table*) : UInt
  fun table_set_selection_mode = uiTableSetSelectionMode(Table*, UInt) : Void
  fun table_on_selection_changed = uiTableOnSelectionChanged(Table*, (Table*, Void*) -> Bool, Void*) : Void

  struct TableSelection
    num_rows : Int
    rows : Int*
  end

  fun table_get_selection = uiTableGetSelection(Table*) : TableSelection*
  fun table_set_selection = uiTableSetSelection(Table*, TableSelection*) : Void
  fun free_table_selection = uiFreeTableSelection(TableSelection*) : Void
end
