shared_module('wallpapers-bing',
  'wallpapers_bing.vala',
  dependencies: [
    dependency('sit-1'),
    libsingularity_dep,
    dependency('libpeas-2'),
    dependency('json-glib-1.0'),
    dependency('gee-0.8'),
  ],
  c_args: ['-DGETTEXT_PACKAGE="singularity-desktop"'],
  install: true,
  install_dir: get_option('libdir') / 'singularity/plugins/wallpapers-bing'
)

configure_file(
  input: 'wallpapers-bing.plugin',
  output: 'wallpapers-bing.plugin',
  copy: true,
  install: true,
  install_dir: get_option('libdir') / 'singularity/plugins/wallpapers-bing'
)
