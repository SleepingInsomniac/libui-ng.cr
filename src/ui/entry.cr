module UI
  class Entry < Control(LibUI::Entry*)
    enum Mode
      Text
      Password
      Search
    end

    getter mode : Mode

    def initialize(@pointer)
      @mode = Mode::Text
    end

    def initialize(@mode : Mode = Mode::Text)
      case @mode
      when Mode::Password
        @pointer = LibUI.new_password_entry
      when Mode::Search
        @pointer = LibUI.new_search_entry
      else
        @pointer = LibUI.new_entry
      end
    end

    def text
      String.new(LibUI.entry_text(self))
    end

    def text=(text : String)
      LibUI.entry_set_text(self, text)
    end

    @@on_changed = Pointer(Void).null
    def on_changed(&block)
      @@on_changed = user_data = ::Box.box(block)
      LibUI.entry_on_changed(self, ->(_sender, user_data) {
        ::Box(typeof(block)).unbox(user_data).call
        true
      }, user_data)
    end

    def readonly?
      LibUI.entry_read_only(self)
    end

    def readonly=(value : Bool)
      LibUI.entry_set_read_only(self, value)
    end
  end
end
