class Target < ISM::Software
    
    def configure
        super

        runLocalTool(name: "Configure",
                     arguments: "--prefix=/usr                          \
                                 --disable-doc                           \
                                 --enable-unicode-properties             \
                                 --enable-pcre16                         \
                                 --enable-pcre32                         \
                                 --enable-pcregrep-libz                  \
                                 --enable-pcregrep-libbz2                \
                                 --enable-pcretest-libreadline           \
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
