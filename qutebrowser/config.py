# Settings of qutebrowser
# Belongs in ~/.config/qutebrowser/config.py or ~/.qutebrowser/config.py

import os
# Load autoconfig.yml
config.load_autoconfig()

# ========== General ==========
c.auto_save.session = True # save the session
c.downloads.location.directory = os.path.expanduser('~/Downloads')  # where downloads go
c.downloads.location.prompt = False  # without asking where
c.editor.command = ['nvim', '-f', '{file}']  # the editor

# ========== Appearance ==========
c.colors.webpage.darkmode.enabled = False # dark mode
c.fonts.default_family = 'Noto Sans CJK SC'  # default font
c.fonts.default_size = '14pt'

# The tab bar
c.tabs.position = 'bottom'
c.tabs.show = 'multiple'
c.tabs.title.format = '{audio}{current_title}'

# ========== Content ==========
c.content.javascript.enabled = True  # JavaScript on
c.content.pdfjs = True  # built-in PDF viewer
c.content.geolocation = False  # no location

# ========== Search engines ==========
c.url.searchengines = {
    'DEFAULT': 'https://www.google.com/search?q={}',
    # 'd': 'https://duckduckgo.com/?q={}',
    # 'w': 'https://en.wikipedia.org/wiki/Special:Search/{}',
    # 'gh': 'https://github.com/search?q={}',
}

# ========== Key bindings ==========
config.bind('M', 'hint links spawn mpv {hint-url}')  # play a video in mpv
config.bind('xb', 'config-cycle statusbar.show always never')  # show or hide the status bar
config.bind('xt', 'config-cycle tabs.show always never')  # show or hide the tab bar

# ========== Privacy ==========
c.content.cookies.accept = 'no-3rdparty'  # first-party cookies only
c.content.headers.user_agent = 'Mozilla/5.0 (X11; Linux x86_64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/91.0.4472.124 Safari/537.36'

# ========== Advanced ==========
c.qt.highdpi = True  # HiDPI
c.url.start_pages = ['https://www.google.com']  # start page

# Alt is the modifier for everything below
# ========== Tabs (with Alt) ==========

# Go to a tab
config.bind('<Alt+Left>', 'tab-prev')
config.bind('<Alt+Right>', 'tab-next')
config.bind('<Alt+j>', 'tab-prev')
config.bind('<Alt+k>', 'tab-next')
config.bind('<Alt+1>', 'tab-focus 1')
config.bind('<Alt+2>', 'tab-focus 2')
config.bind('<Alt+3>', 'tab-focus 3')
config.bind('<Alt+4>', 'tab-focus 4')
config.bind('<Alt+5>', 'tab-focus 5')
config.bind('<Alt+6>', 'tab-focus 6')
config.bind('<Alt+7>', 'tab-focus 7')
config.bind('<Alt+8>', 'tab-focus 8')
config.bind('<Alt+9>', 'tab-focus 9')
config.bind('<Alt+0>', 'tab-focus -1')  # the last tab

# Open and close
config.bind('<Alt+t>', 'open -t')  # new tab
config.bind('<Alt+w>', 'tab-close')  # close this tab

# Move
config.bind('<Alt+Shift+Left>', 'tab-move -')
config.bind('<Alt+Shift+Right>', 'tab-move +')
config.bind('<Alt+Shift+j>', 'tab-move -')
config.bind('<Alt+Shift+k>', 'tab-move +')

# Pin
config.bind('<Alt+p>', 'tab-pin')

# Reopen a closed one
config.bind('<Alt+Shift+w>', 'undo')

# Mute
config.bind('<Alt+m>', 'tab-mute')

# Turn f off for a while (passthrough mode)
config.bind('<Ctrl+Shift+p>', 'mode-enter passthrough', mode='normal')  # enter passthrough mode
config.bind('<Escape>', 'mode-leave', mode='passthrough')  # Esc leaves it

config.bind(';;', 'spawn --userscript blur-page')
