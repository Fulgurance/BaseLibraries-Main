class Target < ISM::Software

    def configure
        super

        runCmakeCommand(arguments:  "-DCMAKE_INSTALL_PREFIX=/usr                \
                                    -DCMAKE_BUILD_TYPE=Release                  \
                                    -DQCA_MAN_INSTALL_DIR:PATH=/usr/share/man   \
                                    #{sourcePath}",
                        path:       buildPath)
    end
    
    def build
        super

        runMakeCommand(path: buildPath)
    end
    
    def prepareInstallation
        super

        runMakeCommand( arguments:  "DESTDIR=#{stagedPath} install",
                    path:       buildPath)
    end

end
