module UI
  class Grid < Control(LibUI::Grid*)
    def initialize(@pointer)
    end

    def initialize
      @pointer = LibUI.new_grid
    end

    def append(control : Control, left : Int, top : Int,
               xspan : Int = 1, yspan : Int = 1,
               hexpand : Bool = false, halign : LibUI::Align = LibUI::Align::Fill,
               vexpand : Bool = false, valign : LibUI::Align = LibUI::Align::Fill)
      LibUI.grid_append(self, control.as_control, left, top, xspan, yspan,
                        hexpand, halign, vexpand, valign)
    end

    def padded?
      LibUI.grid_padded(self)
    end

    def padded=(value : Bool)
      LibUI.grid_set_padded(self, value)
    end
  end
end
