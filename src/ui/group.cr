module UI
  class Group < Control(LibUI::Group*)
    def initialize(@pointer)
    end

    def initialize(title : String)
      @pointer = LibUI.new_group(title)
    end

    def title
      String.new(LibUI.group_title(self))
    end

    def title=(value : String)
      LibUI.group_set_title(self, value)
    end

    def child=(value : Control)
      LibUI.group_set_child(self, value.as_control)
    end

    def margined?
      LibUI.group_margined(self)
    end

    def margined=(value : Bool)
      LibUI.group_set_margined(self, value)
    end
  end
end
