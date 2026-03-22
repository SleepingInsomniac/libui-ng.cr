module UI
  class Form < Control(LibUI::Form*)
    def initialize(@pointer)
    end

    def initialize
      @pointer = LibUI.new_form
    end

    def append(label : String, control : Control, stretchy = false)
      LibUI.form_append(self, label, control.as_control, stretchy)
    end

    def num_children
      LibUI.form_num_children(self)
    end

    def delete(index : Int)
      LibUI.form_delete(self, index)
    end

    def padded?
      LibUI.form_padded(self)
    end

    def padded=(value : Bool)
      LibUI.form_set_padded(self, value)
    end
  end
end
