module UI
  # Mirror of C's struct tm from <time.h>.
  # Fields match the POSIX layout; wday/yday are populated by libui on read.
  @[Extern]
  struct Tm
    property sec : LibC::Int    # seconds [0, 60]
    property min : LibC::Int    # minutes [0, 59]
    property hour : LibC::Int   # hours [0, 23]
    property mday : LibC::Int   # day of month [1, 31]
    property mon : LibC::Int    # months since January [0, 11]
    property year : LibC::Int   # years since 1900
    property wday : LibC::Int   # days since Sunday [0, 6]
    property yday : LibC::Int   # days since January 1 [0, 365]
    property isdst : LibC::Int  # Daylight Saving Time flag

    def initialize(@sec = 0, @min = 0, @hour = 0, @mday = 1,
                   @mon = 0, @year = 0, @wday = 0, @yday = 0, @isdst = 0)
    end
  end

  class DateTimePicker < Control(LibUI::DateTimePicker*)
    enum Mode
      DateTime
      Date
      Time
    end

    getter mode : Mode

    def initialize(@pointer)
      @mode = Mode::DateTime
    end

    def initialize(@mode = Mode::DateTime)
      case @mode
      when Mode::Date
        @pointer = LibUI.new_date_picker
      when Mode::Time
        @pointer = LibUI.new_time_picker
      else
        @pointer = LibUI.new_date_time_picker
      end
    end

    def time : Tm
      tm = Tm.new
      LibUI.date_time_picker_time(self, pointerof(tm).as(LibUI::Tm*))
      tm
    end

    def time=(tm : Tm)
      LibUI.date_time_picker_set_time(self, pointerof(tm).as(LibUI::Tm*))
    end

    @@on_changed = Pointer(Void).null
    def on_changed(&block : Tm ->)
      @@on_changed = user_data = ::Box.box(block)
      LibUI.date_time_picker_on_changed(self, ->(sender, user_data) {
        tm = Tm.new
        LibUI.date_time_picker_time(sender, pointerof(tm).as(LibUI::Tm*))
        ::Box(typeof(block)).unbox(user_data).call(tm)
        true
      }, user_data)
    end
  end
end
