module UI
  class Label < Control(LibUI::Label*)
    def initialize(@pointer)
    end

    def initialize(text : String)
      @pointer = LibUI.new_label(text)
    end

    def text
      String.new(LibUI.label_text(self))
    end

    def text=(text : String)
      LibUI.label_set_text(self, text)
    end
  end
end
