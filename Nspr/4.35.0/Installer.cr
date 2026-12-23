class Target < ISM::Software

    def prepare
        super

        deleteFileLine(path: "#{buildPath}pr/src/misc/Makefile.in",lineNumber: 54)

        replaceFileTextAtLine(path:       "#{buildPath}config/rules.mk",
                                    text:       "$(SHARED_LIBRARY)",
                                    newText:    "$(LIBRARY) $(SHARED_LIBRARY)",
                                    lineNumber: 116)

        replaceFileTextAtLine(path:       "#{buildPath}config/rules.mk",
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
                     path: buildPath)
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
