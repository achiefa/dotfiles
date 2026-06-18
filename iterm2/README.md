# iTerm2

iTerm2 stores all its configuration in a single binary plist
(`~/Library/Preferences/com.googlecode.iterm2.plist`), so unlike the other
tools there's no plain-text config to symlink. This directory carries only the
color theme as a portable preset; your existing iTerm2 preferences are left
untouched.

## Apply the Kanagawa theme (one-time)

1. iTerm2 → **Settings** (⌘,) → **Profiles** → **Colors**
2. Bottom-right **Color Presets…** dropdown → **Import…**
3. Choose `kanagawa.itermcolors` from this directory
4. Open the **Color Presets…** dropdown again and select **Kanagawa**

That's it. To match the rest of the setup you may also want, under
**Profiles → Window**, Transparency ≈ 15% and Blur enabled (the Ghostty config
in the source template used `background-opacity = 0.85`, `background-blur`).

## Why not version the whole plist?

We deliberately keep iTerm2's binary plist out of git: it would be an opaque
blob with unreadable diffs, and adopting it on another machine would overwrite
that machine's entire iTerm2 setup. The theme above is the only piece worth
sharing across machines.
