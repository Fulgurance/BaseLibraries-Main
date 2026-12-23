class Target < ISM::Software
    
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
