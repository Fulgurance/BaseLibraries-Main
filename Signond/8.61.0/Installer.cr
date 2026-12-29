class Target < ISM::Software

    def configure
        super

        runQmakeCommand(arguments:  "PREFIX=/usr    \
                                    LIBDIR=/usr/lib \
                                    #{sourcePath}",
                        path:       buildPath)
    end
    
    def build
        super

        runMakeCommand(path: buildPath)
    end
    
    def prepareInstallation
        super

        runMakeCommand( arguments:  "INSTALL_ROOT=#{stagedPath} install",
                    path:       buildPath)
    end

end
