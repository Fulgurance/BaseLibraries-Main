class Target < ISM::Software

    def prepare
        @buildDirectory = true
        super
    end
    
    def configure
        super

        runQmakeCommand(arguments:  "PREFIX=/usr    \
                                    LIBDIR=/usr/lib \
                                    ..",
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
