class Target < ISM::Software

    def configure
        super

        runLocalTool(name: "Configure",
                     arguments: "--prefix=/usr                          \
                                 --disable-static                        \
                                 --with-curses                           \
                                 --disable-doc",
                     path: buildPath)
    end

    def build
        super

        runMakeCommand( arguments:  "SHLIB_LIBS=\"-lncursesw\"",
                    path:       buildPath)
    end

    def prepareInstallation
        super

        runMakeCommand( arguments:  "SHLIB_LIBS=\"-lncursesw\" DESTDIR=#{stagedPath} install",
                    path:       buildPath)
    end

end
