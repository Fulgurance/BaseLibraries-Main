class Target < ISM::Software

    def configure
        super

        runLocalTool(name: "Configure",
                     arguments: "-p #{stagedPath}usr",
                     path: buildPath)
    end

    def prepareInstallation
        super

        runMakeCommand( arguments:  "install",
                    path:       buildPath)
    end

end
