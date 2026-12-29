class Target < ISM::Software

    def configure
        super

        runLocalTool(name: "Configure",
                     arguments: "--prefix=/usr                          \
                                 --disable-static                        \
                                 --with-curses                           \
                                 --disable-doc",
                     path: inSourceBuildPath)
    end

    def build
        super

        runMakeCommand( arguments:  "SHLIB_LIBS=\"-lncursesw\"",
                    path:       inSourceBuildPath)
    end

    def prepareInstallation
        super

        runMakeCommand( arguments:  "SHLIB_LIBS=\"-lncursesw\" DESTDIR=#{stagedPath} install",
                    path:       inSourceBuildPath)
    end

end
