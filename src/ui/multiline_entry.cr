module UI
  class MultilineEntry < Control(LibUI::MultilineEntry*)
    enum Mode
      Wrapping
      NonWrapping
    end

    getter mode : Mode

    def initialize(@pointer)
      @mode = Mode::Wrapping
    end

    def initialize(@mode = Mode::Wrapping)
      case @mode
      when Mode::NonWrapping
        @pointer = LibUI.new_non_wrapping_multiline_entry
      else
        @pointer = LibUI.new_multiline_entry
      end
    end

    def text
      String.new(LibUI.multiline_entry_text(self))
    end

    def text=(text : String)
      LibUI.multiline_entry_set_text(self, text)
    end

    def append(text : String)
      LibUI.multiline_entry_append(self, text)
    end

    def readonly?
      LibUI.multiline_entry_read_only(self)
    end

    def readonly=(value : Bool)
      LibUI.multiline_entry_set_read_only(self, value)
    end

    @@on_changed = Pointer(Void).null
    def on_changed(&block)
      @@on_changed = user_data = ::Box.box(block)
      LibUI.multiline_entry_on_changed(self, ->(_sender, user_data) {
        ::Box(typeof(block)).unbox(user_data).call
        true
      }, user_data)
    end
  end
end
