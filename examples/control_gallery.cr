require "../src/ui"

def make_basic_controls_page
  vbox = UI::Box.vertical
  vbox.padded = true

  hbox = UI::Box.horizontal
  hbox.padded = true
  vbox.append(hbox)

  hbox.append(UI::Button.new("Button"))
  hbox.append(UI::CheckBox.new("Checkbox"))

  vbox.append(UI::Label.new("This is a label.\nLabels can span multiple lines."))
  vbox.append(UI::Separator.horizontal)

  group = UI::Group.new("Entries")
  group.margined = true
  vbox.append(group, stretchy: true)

  form = UI::Form.new
  form.padded = true
  group.child = form

  form.append("Entry", UI::Entry.new)
  form.append("Password Entry", UI::Entry.new(UI::Entry::Mode::Password))
  form.append("Search Entry", UI::Entry.new(UI::Entry::Mode::Search))
  form.append("Multiline Entry", UI::MultilineEntry.new, stretchy: true)
  form.append("Multiline Entry No Wrap", UI::MultilineEntry.new(UI::MultilineEntry::Mode::NonWrapping), stretchy: true)

  vbox
end

def make_numbers_page
  spinbox = UI::Spinbox.new(0, 100)
  slider = UI::Slider.new(0, 100)
  pbar = UI::ProgressBar.new

  spinbox.on_changed do
    slider.value = spinbox.value
    pbar.value = spinbox.value
  end

  slider.on_changed do
    spinbox.value = slider.value
    pbar.value = slider.value
  end

  hbox = UI::Box.horizontal
  hbox.padded = true

  numbers_group = UI::Group.new("Numbers")
  numbers_group.margined = true
  hbox.append(numbers_group, stretchy: true)

  nvbox = UI::Box.vertical
  nvbox.padded = true
  numbers_group.child = nvbox

  nvbox.append(spinbox)
  nvbox.append(slider)
  nvbox.append(pbar)

  ip = UI::ProgressBar.new
  ip.value = -1
  nvbox.append(ip)

  lists_group = UI::Group.new("Lists")
  lists_group.margined = true
  hbox.append(lists_group, stretchy: true)

  lvbox = UI::Box.vertical
  lvbox.padded = true
  lists_group.child = lvbox

  cbox = UI::Combobox.new
  cbox.append("Combobox Item 1")
  cbox.append("Combobox Item 2")
  cbox.append("Combobox Item 3")
  lvbox.append(cbox)

  ecbox = UI::EditableCombobox.new
  ecbox.append("Editable Item 1")
  ecbox.append("Editable Item 2")
  ecbox.append("Editable Item 3")
  lvbox.append(ecbox)

  rb = UI::RadioButtons.new
  rb.append("Radio Button 1")
  rb.append("Radio Button 2")
  rb.append("Radio Button 3")
  lvbox.append(rb)

  hbox
end

def make_data_choosers_page(mainwin : UI::Window)
  hbox = UI::Box.horizontal
  hbox.padded = true

  lvbox = UI::Box.vertical
  lvbox.padded = true
  hbox.append(lvbox)

  lvbox.append(UI::DateTimePicker.new(UI::DateTimePicker::Mode::Date))
  lvbox.append(UI::DateTimePicker.new(UI::DateTimePicker::Mode::Time))
  lvbox.append(UI::DateTimePicker.new)
  lvbox.append(UI::FontButton.new)
  lvbox.append(UI::ColorButton.new)

  hbox.append(UI::Separator.vertical)

  rvbox = UI::Box.vertical
  rvbox.padded = true
  hbox.append(rvbox, stretchy: true)

  grid = UI::Grid.new
  grid.padded = true
  rvbox.append(grid)

  open_file_entry = UI::Entry.new
  open_file_entry.readonly = true
  open_file_btn = UI::Button.new("  Open File  ")
  open_file_btn.on_clicked do
    filename = UI.open_file(mainwin)
    open_file_entry.text = filename || "(cancelled)"
  end
  grid.append(open_file_btn, 0, 0, hexpand: false, halign: LibUI::Align::Fill, valign: LibUI::Align::Fill)
  grid.append(open_file_entry, 1, 0, hexpand: true, halign: LibUI::Align::Fill, valign: LibUI::Align::Fill)

  open_folder_entry = UI::Entry.new
  open_folder_entry.readonly = true
  open_folder_btn = UI::Button.new("Open Folder")
  open_folder_btn.on_clicked do
    filename = UI.open_folder(mainwin)
    open_folder_entry.text = filename || "(cancelled)"
  end
  grid.append(open_folder_btn, 0, 1, hexpand: false, halign: LibUI::Align::Fill, valign: LibUI::Align::Fill)
  grid.append(open_folder_entry, 1, 1, hexpand: true, halign: LibUI::Align::Fill, valign: LibUI::Align::Fill)

  save_file_entry = UI::Entry.new
  save_file_entry.readonly = true
  save_file_btn = UI::Button.new("  Save File  ")
  save_file_btn.on_clicked do
    filename = UI.save_file(mainwin)
    save_file_entry.text = filename || "(cancelled)"
  end
  grid.append(save_file_btn, 0, 2, hexpand: false, halign: LibUI::Align::Fill, valign: LibUI::Align::Fill)
  grid.append(save_file_entry, 1, 2, hexpand: true, halign: LibUI::Align::Fill, valign: LibUI::Align::Fill)

  msggrid = UI::Grid.new
  msggrid.padded = true
  grid.append(msggrid, 0, 3, xspan: 2, hexpand: false, halign: LibUI::Align::Center, valign: LibUI::Align::Start)

  msg_btn = UI::Button.new("Message Box")
  msg_btn.on_clicked do
    UI.message_box(mainwin, "This is a normal message box.", "More detailed information can be shown here.")
  end
  msggrid.append(msg_btn, 0, 0, halign: LibUI::Align::Fill, valign: LibUI::Align::Fill)

  err_btn = UI::Button.new("Error Box")
  err_btn.on_clicked do
    UI.message_box_error(mainwin, "This message box describes an error.", "More detailed information can be shown here.")
  end
  msggrid.append(err_btn, 1, 0, halign: LibUI::Align::Fill, valign: LibUI::Align::Fill)

  hbox
end

UI.init do
  mainwin = UI::Window.new("libui Control Gallery", 640, 480)
  mainwin.on_closing { UI.quit; true }
  UI.on_should_quit { mainwin.free!; true }

  tab = UI::Tab.new
  mainwin.child = tab
  mainwin.margined = true

  tab.append("Basic Controls", make_basic_controls_page)
  tab.set_margined(0, true)

  tab.append("Numbers and Lists", make_numbers_page)
  tab.set_margined(1, true)

  tab.append("Data Choosers", make_data_choosers_page(mainwin))
  tab.set_margined(2, true)

  mainwin.show
  UI.main
end
