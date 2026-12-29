class Target < ISM::Software

    def prepare
        super

        deleteFileLine(path: "#{sourcePath}/src/Makefile",lineNumber: 63)
    end

    def build
        super

        runMakeCommand(path: inSourceBuildPath)
    end

    def prepareInstallation
        super

        runMakeCommand( arguments:  "DESTDIR=#{stagedPath} install",
                    path:       inSourceBuildPath)
    end

end
