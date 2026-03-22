module UI
  class EditableCombobox < Control(LibUI::EditableCombobox*)
    def initialize(@pointer)
    end

    def initialize
      @pointer = LibUI.new_editable_combobox
    end

    def append(text : String)
      LibUI.editable_combobox_append(self, text)
    end

    def text
      String.new(LibUI.editable_combobox_text(self))
    end

    def text=(text : String)
      LibUI.editable_combobox_set_text(self, text)
    end

    @@on_changed = Pointer(Void).null
    def on_changed(&block)
      @@on_changed = user_data = ::Box.box(block)
      LibUI.editable_combobox_on_changed(self, ->(_sender, user_data) {
        ::Box(typeof(block)).unbox(user_data).call
        true
      }, user_data)
    end
  end
end
