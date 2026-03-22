module UI
  class Window < Control(LibUI::Window*)
    def initialize(title, width, height)
      @pointer = LibUI.new_window(title, width, height, false)
    end

    def title
      String.new(LibUI.window_title(self))
    end

    def title=(value : String)
      LibUI.window_set_title(self, value)
    end

    def position
      LibUI.window_position(self, out x, out y)
      {x, y}
    end

    def position=(xy : Tuple(Int, Int))
      LibUI.window_set_position(self, *xy)
    end

    @@on_position_changed = Pointer(Void).null
    def on_position_changed(&block)
      @@on_position_changed = user_data = ::Box.box(block)
      LibUI.window_on_position_changed(self, ->(_sender, user_data) {
        ::Box(typeof(block)).unbox(user_data).call
        true
      }, user_data)
      self
    end

    def content_size
      LibUI.window_content_size(self, out w, out h)
      {w, h}
    end

    def content_size=(wh : Tuple(Int, Int))
      LibUI.window_set_content_size(self, *wh)
    end

    @@on_content_size_changed = Pointer(Void).null
    def on_content_size_changed(&block)
      @@on_content_size_changed = user_data = ::Box.box(block)
      LibUI.window_on_content_size_changed(self, ->(_sender, user_data) {
        ::Box(typeof(block)).unbox(user_data).call
        true
      }, user_data)
      self
    end

    @@on_closing = Pointer(Void).null
    def on_closing(&block : -> Bool)
      @@on_closing = user_data = ::Box.box(block)
      LibUI.window_on_closing(self, ->(_sender, user_data) {
        ::Box(typeof(block)).unbox(user_data).call
      }, user_data)
      self
    end

    @@on_focus_changed = Pointer(Void).null
    def on_focus_changed(&block)
      @@on_focus_changed = user_data = ::Box.box(block)
      LibUI.window_on_focus_changed(self, ->(_sender, user_data) {
        ::Box(typeof(block)).unbox(user_data).call
        true
      }, user_data)
      self
    end

    def focused?
      LibUI.window_focused(self)
    end

    def borderless?
      LibUI.window_borderless(self)
    end

    def borderless=(value : Bool)
      LibUI.window_set_borderless(self, value)
    end

    def child=(value : Control)
      LibUI.window_set_child(self, value.as_control)
    end

    def margined?
      LibUI.window_margined(self)
    end

    def margined=(value : Bool)
      LibUI.window_set_margined(self, value)
    end

    def resizeable?
      LibUI.window_resizeable(self)
    end

    def resizeable=(value : Bool)
      LibUI.window_set_resizeable(self, value)
    end
  end
end
