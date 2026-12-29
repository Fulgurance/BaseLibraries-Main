class Target < ISM::Software

    def configure
        super

        runLocalTool(name: "Configure",
                     arguments: "-p #{stagedPath}usr",
                     path: inSourceBuildPath)
    end

    def prepareInstallation
        super

        runMakeCommand( arguments:  "install",
                    path:       inSourceBuildPath)
    end

end
