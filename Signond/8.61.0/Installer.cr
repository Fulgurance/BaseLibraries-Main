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
                        path:       buildDirectoryPath,
                        environment:    {"PATH" => "${QT_BINDIR}:$PATH"})
    end
    
    def build
        super

        makeSource(path: buildDirectoryPath)
    end
    
    def prepareInstallation
        super

        makeSource( arguments:  "INSTALL_ROOT=#{builtSoftwareDirectoryPath}#{Ism.settings.rootPath} install",
                    path:       buildDirectoryPath)
    end

end
