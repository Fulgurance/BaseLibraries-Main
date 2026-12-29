class Target < ISM::Software

    def build
        super

        runMakeCommand( arguments:  "prefix=/usr lib=lib",
                    path:       inSourceBuildPath)
    end

    def prepareInstallation
        super

        runMakeCommand( arguments:  "prefix=#{stagedPath}usr lib=lib install",
                    path:       inSourceBuildPath)
    end

end
