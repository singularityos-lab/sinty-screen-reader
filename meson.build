project('sinty-screen-reader', version: '0.1.0', license: 'GPL-3.0-only', meson_version: '>= 1.0')

built = get_option('foundation_binary')
if built == ''
  foundationc = find_program('foundationc')
  custom_target('sinty-screen-reader',
    output: 'sinty-screen-reader',
    command: [foundationc, 'build', meson.current_source_dir() / 'sinty-screen-reader', '-o', '@OUTPUT@'],
    console: true,
    build_always_stale: true,
    build_by_default: true,
    install: true,
    install_dir: get_option('bindir'),
  )
else
  install_data(built, install_dir: get_option('bindir'), install_mode: 'rwxr-xr-x')
endif

install_data('packaging/dev.sinty.screen-reader.gschema.xml', install_dir: get_option('datadir') / 'glib-2.0/schemas')
import('gnome').post_install(glib_compile_schemas: true)
import('i18n').gettext('sinty-screen-reader', args: ['--from-code=UTF-8'])
