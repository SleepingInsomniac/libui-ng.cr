module UI
  class CheckBox < Control(LibUI::Checkbox*)
    def initialize(@pointer)
    end

    def initialize(text : String)
      @pointer = LibUI.new_checkbox(text)
    end

    def text
      String.new(LibUI.checkbox_text(self))
    end

    def text=(text : String)
      LibUI.checkbox_set_text(self, text)
    end

    @@on_toggled = Pointer(Void).null
    def on_toggled(&block)
      @@on_toggled = user_data = ::Box.box(block)
      LibUI.checkbox_on_toggled(self, ->(_sender, user_data) {
        ::Box(typeof(block)).unbox(user_data).call
        true
      }, user_data)
    end

    def checked?
      LibUI.checkbox_checked(self)
    end

    def checked=(value : Bool)
      LibUI.checkbox_set_checked(self, value)
    end
  end
end
