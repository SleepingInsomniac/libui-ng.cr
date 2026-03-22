module UI
  class Menu < Control(LibUI::Menu*)
    class Item < Control(LibUI::MenuItem*)
      def initialize(@pointer)
      end

      def enable
        LibUI.menu_item_enable(self)
      end

      def disable
        LibUI.menu_item_disable(self)
      end

      @@on_clicked = Pointer(Void).null
      def on_clicked(&block)
        @@on_clicked = user_data = ::Box.box(block)
        LibUI.menu_item_on_clicked(self, ->(_sender, _window, user_data) {
          ::Box(typeof(block)).unbox(user_data).call
          true
        }, user_data)
      end

      def checked?
        LibUI.menu_item_checked(self)
      end

      def checked=(value : Bool)
        LibUI.menu_item_set_checked(self, value)
      end
    end

    def initialize(@pointer)
    end

    def initialize(text : String)
      @pointer = LibUI.new_menu(text)
    end

    def append(text : String)
      ptr = LibUI.menu_append_item(self, text)
      Item.new(ptr)
    end

    def append_check(text : String)
      ptr = LibUI.menu_append_check_item(self, text)
      Item.new(ptr)
    end

    def append_quit
      ptr = LibUI.menu_append_quit_item(self)
      Item.new(ptr)
    end

    def append_preferences
      ptr = LibUI.menu_append_preferences_item(self)
      Item.new(ptr)
    end

    def append_about
      ptr = LibUI.menu_append_about_item(self)
      Item.new(ptr)
    end

    def append_separator
      LibUI.menu_append_separator(self)
    end
  end
end
