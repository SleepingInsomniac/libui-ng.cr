module UI
  class Button < Control(LibUI::Button*)
    def initialize(@pointer)
    end

    def initialize(text : String)
      @pointer = LibUI.new_button(text)
    end

    def text
      String.new(LibUI.button_text(self))
    end

    def text=(text : String)
      LibUI.button_set_text(self, text)
    end

    @@on_clicked = Pointer(Void).null
    def on_clicked(&block)
      @@on_clicked = user_data = ::Box.box(block)
      LibUI.button_on_clicked(self, ->(_sender, user_data) {
        ::Box(typeof(block)).unbox(user_data).call
        true
      }, user_data)
    end
  end
end
