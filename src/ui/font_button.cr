module UI
  class FontButton < Control(LibUI::FontButton*)
    def initialize(@pointer)
    end

    def initialize
      @pointer = LibUI.new_font_button
    end

    @@on_changed = Pointer(Void).null
    def on_changed(&block)
      @@on_changed = user_data = ::Box.box(block)
      LibUI.font_button_on_changed(self, ->(_sender, user_data) {
        ::Box(typeof(block)).unbox(user_data).call
        true
      }, user_data)
    end
  end
end
