class Target < ISM::Software
    
    def build
        super

        runMakeCommand( arguments:  "PREFIX=/usr",
                    path:       inSourceBuildPath)
    end
    
    def prepareInstallation
        super

        runMakeCommand( arguments:  "DESTDIR=#{stagedPath} PREFIX=/usr install",
                    path:       inSourceBuildPath)
    end

end
