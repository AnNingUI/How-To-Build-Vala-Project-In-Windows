project('test1', ['c', 'vala'], version: '0.1')

dependencies = [
  dependency('glib-2.0'),
  dependency('gobject-2.0'),
  dependency('gtk4'),
]

# 添加平台特定的编译参数
platform_cflags = []
if host_machine.system() == 'windows'
  platform_cflags = ['-mwindows']
endif

exe = executable(
  'test1',
  'test1.vala',
  dependencies: dependencies,
  install: true,
  c_args: platform_cflags,
)

test('basic', exe)