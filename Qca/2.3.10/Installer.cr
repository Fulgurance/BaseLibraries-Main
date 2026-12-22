class Target < ISM::Software

    def prepare
        @buildDirectory = true
        @buildDirectoryNames["MainBuild5"] = "mainBuild5"
        super
    end
    
    def configure
        super

        if option(name: "Qt5")
            runCmakeCommand(arguments:  "-DCMAKE_INSTALL_PREFIX=/usr               \
                                        -DCMAKE_BUILD_TYPE=Release                 \
                                        -DQT6=OFF                                  \
                                        -DQCA_MAN_INSTALL_DIR=/usr/share/man       \
                                        ..",
                            path:       buildPath(entry: "MainBuild5"))
        end

        runCmakeCommand(arguments:  "-DCMAKE_INSTALL_PREFIX=/usr               \
                                    -DCMAKE_BUILD_TYPE=Release                 \
                                    -DQT6=ON                                   \
                                    -DQCA_MAN_INSTALL_DIR=/usr/share/man       \
                                    ..",
                        path:       buildPath)
    end
    
    def build
        super

        if option(name: "Qt5")
            runMakeCommand(path: buildPath(entry: "MainBuild5"))
        end

        runMakeCommand(path: buildPath)
    end

    def prepareInstallation
        super

        if option(name: "Qt5")
            runMakeCommand( arguments:  "DESTDIR=#{stagedPath} install",
                    path:       buildPath(entry: "MainBuild5"))
        end

        runMakeCommand( arguments:  "DESTDIR=#{stagedPath} install",
                    path:       buildPath)
    end

end
