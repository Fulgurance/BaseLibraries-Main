class Target < ISM::Software
    
    def configure
        super

        runLocalTool(name: "Configure",
                     arguments: "--prefix=/usr                                          \
                                 --disable-doc                                           \
                                 --enable-unicode                                        \
                                 --enable-jit                                            \
                                 --enable-pcre2-16                                       \
                                 --enable-pcre2-32                                       \
                                 --enable-pcre2grep-libz                                 \
                                 #{option(name: "Bzip2") ? "--enable-pcre2grep-libbz2" : ""}   \
                                 --disable-static",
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
