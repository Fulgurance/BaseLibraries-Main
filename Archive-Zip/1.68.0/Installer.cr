class Target < ISM::Software

    def build
        super

        runPerlMakefileCommand(path: buildPath)
        runMakeCommand(path: buildPath)
    end
    
    def prepareInstallation
        super

        runMakeCommand( arguments:  "DESTDIR=#{stagedPath} install",
                    path:       buildPath)
    end

end
