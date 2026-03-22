module UI
  class ColorButton < Control(LibUI::ColorButton*)
    def initialize(@pointer)
    end

    def initialize
      @pointer = LibUI.new_color_button
    end

    def color : {Float64, Float64, Float64, Float64}
      LibUI.color_button_color(self, out r, out g, out b, out a)
      {r, g, b, a}
    end

    def color=(rgba : Tuple(Float64, Float64, Float64, Float64))
      LibUI.color_button_set_color(self, *rgba)
    end

    @@on_changed = Pointer(Void).null
    def on_changed(&block)
      @@on_changed = user_data = ::Box.box(block)
      LibUI.color_button_on_changed(self, ->(_sender, user_data) {
        ::Box(typeof(block)).unbox(user_data).call
        true
      }, user_data)
    end
  end
end
