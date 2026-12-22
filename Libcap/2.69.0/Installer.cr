class Target < ISM::Software

    def prepare
        super

        deleteFileLine(path: "#{buildPath}/libcap/Makefile",lineNumber: 190)
        deleteFileLine(path: "#{buildPath}/libcap/Makefile",lineNumber: 200)
    end

    def build
        super

        runMakeCommand( arguments:  "prefix=/usr lib=lib",
                    path:       buildPath)
    end

    def prepareInstallation
        super

        runMakeCommand( arguments:  "prefix=#{stagedPath}usr lib=lib install",
                    path:       buildPath)
    end

end
