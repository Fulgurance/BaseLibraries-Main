class Target < ISM::Software

    def configure
        super

        configureSource(arguments:  "--prefix=/usr          \
                                    --disable-debuginfod    \
                                    --enable-libdebuginfod=dummy",
                        path:       buildDirectoryPath)
    end

    def build
        super

        makeSource(path: buildDirectoryPath)
    end

    def prepareInstallation
        super

        makeSource( arguments:  "-C libelf DESTDIR=#{builtSoftwareDirectoryPath}/#{rootPath} install",
                    path:       buildDirectoryPath)

        makeDirectory("#{builtSoftwareDirectoryPath}#{rootPath}usr/lib/pkgconfig")

        copyFile(   "#{buildDirectoryPath}config/libelf.pc",
                    "#{builtSoftwareDirectoryPath}#{rootPath}usr/lib/pkgconfig/libelf.pc")

        deleteFile("#{builtSoftwareDirectoryPath}#{rootPath}usr/lib/libelf.a")
    end

end
