module UI
  class RadioButtons < Control(LibUI::RadioButtons*)
    def initialize(@pointer)
    end

    def initialize
      @pointer = LibUI.new_radio_buttons
    end

    def append(text : String)
      LibUI.radio_buttons_append(self, text)
    end

    def selected?
      index = LibUI.radio_buttons_selected(self)
      index >= 0 ? index : nil
    end

    def selected=(index : Int?)
      LibUI.radio_buttons_set_selected(self, index.nil? ? -1 : index)
    end

    @@on_selected = Pointer(Void).null
    def on_selected(&block : Int32 ->)
      @@on_selected = user_data = ::Box.box(block)
      LibUI.radio_buttons_on_selected(self, ->(sender, user_data) {
        index = LibUI.radio_buttons_selected(sender)
        ::Box(typeof(block)).unbox(user_data).call(index)
        true
      }, user_data)
    end
  end
end
