module UI
  class Spinbox < Control(LibUI::Spinbox*)
    def initialize(@pointer)
    end

    def initialize(min : Int, max : Int)
      @pointer = LibUI.new_spinbox(min, max)
    end

    def value
      LibUI.spinbox_value(self)
    end

    def value=(value : Int)
      LibUI.spinbox_set_value(self, value)
    end

    @@on_changed = Pointer(Void).null
    def on_changed(&block)
      @@on_changed = user_data = ::Box.box(block)
      LibUI.spinbox_on_changed(self, ->(_sender, user_data) {
        ::Box(typeof(block)).unbox(user_data).call
        true
      }, user_data)
    end
  end
end
