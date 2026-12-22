class Target < ISM::Software
    
    def prepare
        super

        replaceFileText(path:       "#{buildPath}/Makefile.sharedlibrary",
                        text:       "-Os",
                        newText:    "-O2")
    end

    def build
        super

        runMakeCommand( arguments:  "-f Makefile.sharedlibrary INSTALL_PREFIX=/usr",
                    path:       buildPath)
    end
    
    def prepareInstallation
        super

        runMakeCommand( arguments:  "-f Makefile.sharedlibrary DESTDIR=#{stagedPath} INSTALL_PREFIX=/usr install",
                    path:       buildPath)
    end

end
