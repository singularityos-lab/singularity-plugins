shared_module('status-monitor',
  'status-monitor.vala',
  dependencies: [dependency('sit-1'), libsingularity_dep, system_dep, dependency('libpeas-2')],
  install: true,
  install_dir: get_option('libdir') / 'singularity/plugins/status-monitor'
)

configure_file(
  input: 'status-monitor.plugin',
  output: 'status-monitor.plugin',
  copy: true,
  install: true,
  install_dir: get_option('libdir') / 'singularity/plugins/status-monitor'
)
