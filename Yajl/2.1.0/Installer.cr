class Target < ISM::Software

    def extract
        super

        moveFile(   path: "#{workPath}/yajl-2.1.0",
                    newPath: "#{workPath}/2.1.0")
    end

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
