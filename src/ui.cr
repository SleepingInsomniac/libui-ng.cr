require "./libui.cr"

module UI
  VERSION = {{ `shards version`.stringify }}

  alias AnyControl = Window | Box | Label | Menu | Entry | Button | CheckBox | Group | Tab |
                    Spinbox | Slider | ProgressBar | Separator | Combobox | EditableCombobox |
                    RadioButtons | DateTimePicker | MultilineEntry | Form | Grid |
                    FontButton | ColorButton

  class Error < Exception
  end

  def self.init
    o = LibUI::InitOptions.new
    err = LibUI.init(pointerof(o))
    if !err.null?
      raise Error.new(String.new(err))
    end
  end

  def self.uninit
    LibUI.uninit
  end

  def self.init(&block)
    self.init
    yield
  ensure
    # self.uninit
  end

  def self.setup_loop
    LibUI.main_steps
  end

  def self.step(wait = 1)
    LibUI.main_step(wait)
  end

  def self.quit
    LibUI.quit
  end

  def self.main
    LibUI.main
  end

  @@on_should_quit = Pointer(Void).null
  def self.on_should_quit(&block : -> Bool)
    @@on_should_quit = user_data = ::Box.box(block)
    LibUI.on_should_quit(->(user_data) {
      ::Box(typeof(block)).unbox(user_data).call
    }, user_data)
  end

  def self.message_box(parent : Window, title : String, description : String)
    LibUI.msg_box(parent, title, description)
  end

  def self.message_box_error(parent : Window, title : String, description : String)
    LibUI.msg_box_error(parent, title, description)
  end

  def self.open_file(parent : Window) : String?
    ptr = LibUI.open_file(parent)
    return nil if ptr.null?
    str = String.new(ptr)
    LibUI.free_text(ptr)
    str
  end

  def self.open_folder(parent : Window) : String?
    ptr = LibUI.open_folder(parent)
    return nil if ptr.null?
    str = String.new(ptr)
    LibUI.free_text(ptr)
    str
  end

  def self.save_file(parent : Window) : String?
    ptr = LibUI.save_file(parent)
    return nil if ptr.null?
    str = String.new(ptr)
    LibUI.free_text(ptr)
    str
  end
end

require "./ui/control"
require "./ui/window"
require "./ui/button"
require "./ui/box"
require "./ui/check_box"
require "./ui/entry"
require "./ui/label"
require "./ui/tab"
require "./ui/group"
require "./ui/spinbox"
require "./ui/slider"
require "./ui/progress_bar"
require "./ui/separator"
require "./ui/combobox"
require "./ui/editable_combobox"
require "./ui/radio_buttons"
require "./ui/date_time_picker"
require "./ui/multiline_entry"
require "./ui/menu"
require "./ui/form"
require "./ui/grid"
require "./ui/font_button"
require "./ui/color_button"
