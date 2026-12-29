class Target < ISM::Software

    def configure
        super

        runLocalTool(name: "Configure",
                     arguments: "--prefix=/usr          \
                                 --disable-debuginfod    \
                                 --enable-libdebuginfod=dummy",
                     path: inSourceBuildPath)
    end

    def build
        super

        runMakeCommand(path: inSourceBuildPath)
    end

    def prepareInstallation
        super

        runMakeCommand( arguments:  "-C libelf DESTDIR=#{stagedPath} install",
                    path:       inSourceBuildPath)

        createDirectory(path: "#{stagedPath}usr/lib/pkgconfig")

        copyFile(   path: "#{inSourceBuildPath}/config/libelf.pc",
                    targetPath: "#{stagedPath}usr/lib/pkgconfig/libelf.pc")

        deleteFile(path: "#{stagedPath}usr/lib/libelf.a")
    end

end
