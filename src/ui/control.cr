module UI
  class Control(T)
    @pointer : T

    getter parent : AnyControl? = nil
    getter children : Array(AnyControl) = [] of AnyControl
    getter? freed : Bool = false

    def initialize(@pointer)
    end

    def parent_pointer
      LibUI.control_parent(as_control)
    end

    def parent=(control : Control)
      @parent = control
      return if parent_pointer.address == control.as_control.address

      LibUI.control_set_parent(as_control, control.as_control)
    end

    def toplevel?
      LibUI.control_toplevel(as_control)
    end

    def visible?
      LibUI.control_visible(as_control)
    end

    def show
      LibUI.control_show(as_control)
    end

    def hide
      LibUI.control_hide(as_control)
    end

    def enabled?
      LibUI.control_enabled(as_control)
    end

    def enable
      LibUI.control_enable(as_control)
    end

    def disable
      LibUI.control_disable(as_control)
    end

    def as_control
      @pointer.as(LibUI::Control*)
    end

    def native_pointer
      Pointer(Void).new(LibUI.control_handle(as_control))
    end

    def free!
      return if freed?

      LibUI.control_destroy(as_control)
      @freed = true
    end

    def to_unsafe
      raise "Call after free" if freed?
      @pointer
    end

    def finalize
      free! if toplevel?
    end
  end
end
