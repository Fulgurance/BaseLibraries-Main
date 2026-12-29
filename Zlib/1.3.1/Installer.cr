class Target < ISM::Software

    def configure
        super

        runLocalTool(name: "Configure",
                     arguments: "--prefix=/usr",
                     path: inSourceBuildPath)

        if option(name: "Minizip")
            runAutoreconfCommand(   arguments:  "-fiv",
                                    path:       "#{inSourceBuildPath}/contrib/minizip")

            runLocalTool(name: "Minizip",
                         arguments: "--prefix=/usr  \
                                     --enable-shared \
                                     --disable-static",
                         path: "#{inSourceBuildPath}/contrib/minizip")
        end
    end

    def build
        super

        runMakeCommand(path: inSourceBuildPath)

        if option(name: "Minizip")
            runMakeCommand(arguments: "zlib_top_builddir=\"#{inSourceBuildPath}\"",
                       path: "#{inSourceBuildPath}/contrib/minizip")
        end
    end

    def prepareInstallation
        super

        runMakeCommand( arguments:  "DESTDIR=#{stagedPath} install",
                    path:       inSourceBuildPath)

        deleteFile(path: "#{stagedPath}/usr/lib/libz.a")

        if option(name: "Minizip")
            runMakeCommand( arguments:  "DESTDIR=#{stagedPath} install",
                        path:       "#{inSourceBuildPath}/contrib/minizip")
        end
    end

end
