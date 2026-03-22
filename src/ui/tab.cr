module UI
  class Tab < Control(LibUI::Tab*)
    def initialize(@pointer)
    end

    def initialize
      @pointer = LibUI.new_tab
    end

    def selected?
      LibUI.tab_selected(self)
    end

    def selected=(value : Bool)
      LibUI.tab_set_selected(self, value)
    end

    @@on_selected = Pointer(Void).null
    def on_selected(&block)
      @@on_selected = user_data = ::Box.box(block)
      LibUI.tab_on_selected(self, ->(_sender, user_data) {
        ::Box(typeof(block)).unbox(user_data).call
        true
      }, user_data)
    end

    def append(title : String, control : Control)
      LibUI.tab_append(self, title, control.as_control)
    end

    def insert_at(title : String, index : Int, control : Control)
      LibUI.tab_insert_at(self, title, index, control)
    end

    def delete_at(index : Int)
      LibUI.tab_delete(self, index)
    end

    def pages
      LibUI.tab_num_pages(self)
    end

    def margined?(index : Int)
      LibUI.tab_margined(self, index)
    end

    def set_margined(index : Int, value : Bool)
      LibUI.tab_set_margined(self, index, value)
    end
  end
end
