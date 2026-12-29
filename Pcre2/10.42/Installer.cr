class Target < ISM::Software
    
    def configure
        super

        runLocalTool(name: "Configure",
                     arguments: "--prefix=/usr                          \
                                 --docdir=/usr/share/doc/#{versionName}  \
                                 --enable-unicode                        \
                                 --enable-jit                            \
                                 --enable-pcre2-16                       \
                                 --enable-pcre2-32                       \
                                 --enable-pcre2grep-libz                 \
                                 --enable-pcre2grep-libbz2               \
                                 --enable-pcre2test-libreadline          \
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
