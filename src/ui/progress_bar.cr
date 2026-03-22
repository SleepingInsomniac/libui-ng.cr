module UI
  class ProgressBar < Control(LibUI::ProgressBar*)
    def initialize(@pointer)
    end

    def initialize
      @pointer = LibUI.new_progress_bar
    end

    # -1 indicates indefinite time
    def value
      LibUI.progress_bar_value(self)
    end

    def value=(value : Int)
      LibUI.progress_bar_set_value(self, value)
    end
  end
end
