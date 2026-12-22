class Target < ISM::Software
    
    def configure
        super

        runConfigureCommand(arguments:  "--prefix=/usr                                          \
                                    --disable-doc                                           \
                                    --enable-unicode                                        \
                                    --enable-jit                                            \
                                    --enable-pcre2-16                                       \
                                    --enable-pcre2-32                                       \
                                    --enable-pcre2grep-libz                                 \
                                    #{option(name: "Bzip2") ? "--enable-pcre2grep-libbz2" : ""}   \
                                    --disable-static",
                        path:       buildPath)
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
