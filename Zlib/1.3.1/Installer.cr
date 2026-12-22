class Target < ISM::Software

    def prepare
        if option(name: "Minizip")
            @buildDirectory = true
            @buildDirectoryNames["Minizip"] = "contrib/minizip/"
        end

        super
    end

    def configure
        super

        runConfigureCommand(arguments:  "--prefix=/usr",
                        path:       buildPath)

        if option(name: "Minizip")
            runAutoreconfCommand(   arguments:  "-fiv",
                                    path:       buildPath(entry: "Minizip"))

            runConfigureCommand(arguments:          "--prefix=/usr  \
                                                --enable-shared \
                                                --disable-static",
                            path:               buildPath(entry: "Minizip"),
                            relatedToMainBuild: false)
        end
    end

    def build
        super

        runMakeCommand(path: buildPath)

        if option(name: "Minizip")
            runMakeCommand(arguments: "zlib_top_builddir=\"#{buildPath}\"",
                       path: buildPath(entry: "Minizip"))
        end
    end

    def prepareInstallation
        super

        runMakeCommand( arguments:  "DESTDIR=#{stagedPath} install",
                    path:       buildPath)

        deleteFile(path: "#{stagedPath}/usr/lib/libz.a")

        if option(name: "Minizip")
            runMakeCommand( arguments:  "DESTDIR=#{stagedPath} install",
                        path:       buildPath(entry: "Minizip"))
        end
    end

end
