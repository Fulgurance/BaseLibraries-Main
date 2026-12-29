class Target < ISM::Software
    
    def configure
        super

        runLocalTool(name: "Configure",
                     arguments: "--prefix=/usr                                      \
                                 --sysconfdir=/etc                                   \
                                 --disable-static                                    \
                                 --with-history                                      \
                                 --with-python=\"#{get(variable: "PYTHON")}\"                      \
                                 #{option(name: "Icu") ? "--with-icu" : "--without-icu"}   \
                                 --docdir=/usr/share/doc/#{versionName}",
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
