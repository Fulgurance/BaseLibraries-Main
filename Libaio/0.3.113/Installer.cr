class Target < ISM::Software

    def prepare
        super

        deleteFileLine(path: "#{buildPath}src/Makefile",lineNumber: 63)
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
