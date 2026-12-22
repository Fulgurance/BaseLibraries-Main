class Target < ISM::Software

    def configure
        super

        runLocalTool(name: "Autogen",
                path:   buildPath)

        runConfigureCommand(arguments:  "--prefix=/usr      \
                                    --sysconfdir=/etc   \
                                    --disable-static",
                        path:       buildPath)
    end

    def build
        super

        runMakeCommand(path: buildPath)
    end

    def prepareInstallation
        super

        runMakeCommand( arguments: "DESTDIR=#{stagedPath} install",
                    path:       buildPath)
    end

end
