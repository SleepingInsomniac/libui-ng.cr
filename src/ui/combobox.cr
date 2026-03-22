module UI
  class Combobox < Control(LibUI::Combobox*)
    def initialize(@pointer)
    end

    def initialize
      @pointer = LibUI.new_combobox
    end

    def append(text : String)
      LibUI.combobox_append(self, text)
    end

    def insert_at(index : Int, text : String)
      LibUI.combobox_insert_at(self, index, text)
    end

    def delete(index : Int)
      LibUI.combobox_delete(self, index)
    end

    def clear
      LibUI.combobox_clear(self)
    end

    def num_items
      LibUI.combobox_num_items(self)
    end

    def selected?
      LibUI.combobox_selected(self)
    end

    def selected=(index : Int)
      LibUI.combobox_set_selected(self, index)
    end

    @@on_selected = Pointer(Void).null
    def on_selected(&block : Int32 ->)
      @@on_selected = user_data = ::Box.box(block)
      LibUI.combobox_on_selected(self, ->(_sender, user_data) {
        ::Box(typeof(block)).unbox(user_data).call(index)
        true
      }, user_data)
    end
  end
end
