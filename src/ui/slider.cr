module UI
  class Slider < Control(LibUI::Slider*)
    def initialize(@pointer)
    end

    def initialize(min : Int, max : Int)
      @pointer = LibUI.new_slider(min, max)
    end

    def value
      LibUI.slider_value(self)
    end

    def value=(value : Int)
      LibUI.slider_set_value(self, value)
    end

    def tool_tip?
      LibUI.slider_has_tool_tip(self)
    end

    def tool_tip=(value : Bool)
      LibUI.slider_set_has_tool_tip(self, value)
    end

    def set_range(min : Int, max : Int)
      LibUI.slider_set_range(self, min, max)
    end

    @@on_changed = Pointer(Void).null
    def on_changed(&block)
      @@on_changed = user_data = ::Box.box(block)
      LibUI.slider_on_changed(self, ->(_sender, user_data) {
        ::Box(typeof(block)).unbox(user_data).call
        true
      }, user_data)
    end

    @@on_released = Pointer(Void).null
    def on_released(&block)
      @@on_released = user_data = ::Box.box(block)
      LibUI.slider_on_released(self, ->(_sender, user_data) {
        ::Box(typeof(block)).unbox(user_data).call
        true
      }, user_data)
    end
  end
end
