class Target < ISM::Software

    def prepare
        @buildDirectory = true
        @buildDirectoryNames["MainBuild"] = "source"
        super
    end
    
    def configure
        super

        runConfigureCommand(arguments:          "--prefix=/usr",
                        path:               buildPath,
                        configureDirectory: @buildDirectoryNames["MainBuild"])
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
