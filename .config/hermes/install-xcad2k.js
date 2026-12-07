(() => {
  if (!window.hermesDesktop?.themes) throw new Error('Run this in the Hermes Desktop console.');

  const palette = ({ background, foreground, sidebar, card, input, muted, border, primary, onPrimary, selection, error, onError }) => ({
    background, foreground, sidebarBackground: sidebar, sidebarBorder: border,
    card, cardForeground: foreground, popover: card, popoverForeground: foreground,
    muted: card, mutedForeground: muted, border, input,
    primary, primaryForeground: onPrimary, ring: primary, composerRing: primary,
    midground: primary, midgroundForeground: onPrimary,
    accent: selection, accentForeground: foreground, secondary: card, secondaryForeground: foreground,
    userBubble: card, userBubbleBorder: border, destructive: error, destructiveForeground: onError,
  });

  // shortcut: Hermes Desktop does not yet import a paired local theme file; use its renderer theme registry until it does.
  const key = 'hermes-desktop-user-themes-v1';
  const themes = JSON.parse(localStorage.getItem(key) ?? '{}');
  if (!themes || typeof themes !== 'object' || Array.isArray(themes)) throw new Error('Unexpected Hermes theme registry format.');
  themes.xcad2k = {
    name: 'xcad2k', label: 'xcad2k', description: 'The Digital Life purple-to-cyan terminal colors',
    colors: palette({ background: '#EFEFEF', foreground: '#303030', sidebar: '#E6E6E6', card: '#FAFAFA', input: '#FAFAFA', muted: '#555555', border: '#858585', primary: '#005B74', onPrimary: '#FFFFFF', selection: '#D5D5D5', error: '#7F399F', onError: '#FFFFFF' }),
    darkColors: palette({ background: '#1D1D1D', foreground: '#D1D1D1', sidebar: '#171717', card: '#252525', input: '#171717', muted: '#A7A7A7', border: '#666666', primary: '#5AC8FF', onPrimary: '#1D1D1D', selection: '#515151', error: '#BA5AFF', onError: '#171717' }),
    terminal: { foreground: '#333139', cursor: '#333333', selectionBackground: '#D5D5D5', black: '#222026', red: '#7D1ED0', green: '#5929C7', yellow: '#3928C3', blue: '#263BD1', magenta: '#205FB4', cyan: '#006783', white: '#333139', brightBlack: '#595460', brightRed: '#7F399F', brightGreen: '#6747AD', brightYellow: '#5143BF', brightBlue: '#3858BB', brightMagenta: '#3F68AC', brightCyan: '#005B74', brightWhite: '#443F4D' },
    darkTerminal: { foreground: '#CCCCCC', cursor: '#FFFFFF', selectionBackground: '#515151', black: '#000000', red: '#A52AFF', green: '#7129FF', yellow: '#3D2AFF', blue: '#2B4FFF', magenta: '#2883FF', cyan: '#28B9FF', white: '#CFCFCF', brightBlack: '#2F2F2F', brightRed: '#BA5AFF', brightGreen: '#905AFF', brightYellow: '#685AFF', brightBlue: '#5C78FF', brightMagenta: '#5EA2FF', brightCyan: '#5AC8FF', brightWhite: '#FFFFFF' },
  };
  localStorage.setItem(key, JSON.stringify(themes));
  return 'xcad2k installed. Reopen Hermes Desktop and select xcad2k in Settings > Appearance > Theme.';
})();
