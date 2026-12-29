class Target < ISM::Software

    def configure
        super

        runLocalTool(name: "Configure",
                     arguments: "--prefix=/usr",
                     path: "#{inSourceBuildPath}/source")
    end

    def build
        super

        runMakeCommand(path: "#{inSourceBuildPath}/source")
    end
    
    def prepareInstallation
        super

        runMakeCommand( arguments:  "DESTDIR=#{stagedPath} install",
                    path:       "#{inSourceBuildPath}/source")
    end

end
