project 'pcb-printer-host'

-- @modules@
module 'llae'
module 'libpng'
module 'git://github.com/andryblack/gerber-parser.git;proto=https'

-- @lock@
lock_module{"gerber-parser","0833291e6d575706a5b2af7ceae8e4eee58e14d6"}
lock_module{"llae","b9abf48af609ad5d4e9297a07e474891e6d45f30"}
-- @endlock@

config('llae','extern_main',true)

cmodule 'rasterizator'
cmodule 'camera'

premake{
	project = [[
		includedirs{
			'include'
		}
		files{
			<%= format_file('src','*.cpp')%>,
			<%= format_file('src','*.h')%>,

			
			<%= format_file('src/camera','*.cpp')%>,
			<%= format_file('src/camera','*.h')%>,
		}
		filter{'system:linux'}
		files {
			<%= format_file('src/camera/linux','*.cpp')%>,
			<%= format_file('src/camera/linux','*.h')%>,
		}
		filter{'system:macosx'}
		files {
			<%= format_file('src/camera/osx','*.cpp')%>,
			<%= format_file('src/camera/osx','*.mm')%>,
			<%= format_file('src/camera/osx','*.h')%>,
		}
		links {
			'ImageIO.framework',
			'CoreGraphics.framework',
			'CoreMedia.framework',
			'CoreVideo.framework',
			'AVFoundation.framework',
			'Foundation.framework',
			'VideoToolbox.framework'
		}
		filter{}
	]]
}