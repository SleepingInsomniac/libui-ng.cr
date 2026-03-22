module UI
  class Separator < Control(LibUI::Separator*)
    def initialize(@pointer)
    end

    def self.horizontal
      new(LibUI.new_horizontal_separator)
    end

    def self.vertical
      new(LibUI.new_vertical_separator)
    end
  end
end
