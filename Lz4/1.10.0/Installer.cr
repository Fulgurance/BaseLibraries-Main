class Target < ISM::Software
    
    def build
        super

        runMakeCommand( arguments:  "PREFIX=/usr",
                    path:       buildPath)
    end
    
    def prepareInstallation
        super

        runMakeCommand( arguments:  "DESTDIR=#{stagedPath} PREFIX=/usr install",
                    path:       buildPath)
    end

end
