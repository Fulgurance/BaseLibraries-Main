class Target < ISM::Software

    def configure
        super

        runLocalTool(name: "Configure",
                     arguments: "--prefix=/usr                          \
                                 --enable-cxx                            \
                                 --disable-static                        \
                                 --disable-doc",
                     path: inSourceBuildPath)
    end

    def build
        super

        runMakeCommand(path: inSourceBuildPath)
    end

    def prepareInstallation
        super

        runMakeCommand( arguments:   "DESTDIR=#{stagedPath} install",
                    path: inSourceBuildPath)
    end

end
