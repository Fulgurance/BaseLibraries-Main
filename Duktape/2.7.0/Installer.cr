class Target < ISM::Software
    
    def prepare
        super

        replaceFileText(path:       "#{sourcePath}/Makefile.sharedlibrary",
                        text:       "-Os",
                        newText:    "-O2")
    end

    def build
        super

        runMakeCommand( arguments:  "-f Makefile.sharedlibrary INSTALL_PREFIX=/usr",
                    path:       inSourceBuildPath)
    end
    
    def prepareInstallation
        super

        runMakeCommand( arguments:  "-f Makefile.sharedlibrary DESTDIR=#{stagedPath} INSTALL_PREFIX=/usr install",
                    path:       inSourceBuildPath)
    end

end
