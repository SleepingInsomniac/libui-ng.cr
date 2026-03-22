module UI
  class Box < Control(LibUI::Box*)
    def self.vertical
      new(LibUI.new_vertical_box)
    end

    def self.horizontal
      new(LibUI.new_horizontal_box)
    end

    def initialize(@pointer)
    end

    def append(child : Control, stretchy = false)
      LibUI.box_append(self, child.as_control, stretchy)
      child.parent = self
      children << child
    end

    def num_children
      LibUI.box_num_children(self)
    end

    def delete(index : Int)
      LibUI.box_delete(self, index)
    end

    def padded?
      LibUI.box_padded(self)
    end

    def padded=(value : Bool)
      LibUI.box_set_padded(self, value)
    end
  end
end
