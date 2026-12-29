class Target < ISM::Software

    def prepare
        super

        deleteFileLine(path: "#{sourcePath}/pr/src/misc/Makefile.in",lineNumber: 54)

        replaceFileTextAtLine(path:       "#{sourcePath}/config/rules.mk",
                                    text:       "$(SHARED_LIBRARY)",
                                    newText:    "$(LIBRARY) $(SHARED_LIBRARY)",
                                    lineNumber: 116)

        replaceFileTextAtLine(path:       "#{sourcePath}/config/rules.mk",
                                    text:       "$(SHARED_LIBRARY)",
                                    newText:    "$(LIBRARY) $(SHARED_LIBRARY)",
                                    lineNumber: 125)
    end
    
    def configure
        super

        runLocalTool(name: "Configure",
                     arguments: "--prefix=/usr  \
                                 --with-mozilla  \
                                 --with-pthreads \
                                 --enable-64bit",
                     path: inSourceBuildPath)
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
