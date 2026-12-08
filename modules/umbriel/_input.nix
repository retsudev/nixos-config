{
  input = {
    keyboard = {
      layout = "us,ru";
      options = "grp:alt_shift_toggle";
    };

    mouse.accel_profile = "flat";

    touchpad = {
      accel_profile = "flat";
      natural_scroll = true;
      disable_while_typing = true;

      # With a vertical workspace axis Umbriel scrolls the horizontal strip
      # on the perpendicular swipe, even though both use the same action name.
      gestures.three_finger = {
        up = "workspaces";
        down = "workspaces";
        left = "workspaces";
        right = "workspaces";
      };
    };
  };
}
