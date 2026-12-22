class Target < ISM::Software
    
    def configure
        super

        runConfigureCommand(arguments:  "--prefix=/usr                          \
                                    --disable-doc                           \
                                    --enable-unicode-properties             \
                                    --enable-pcre16                         \
                                    --enable-pcre32                         \
                                    --enable-pcregrep-libz                  \
                                    --enable-pcregrep-libbz2                \
                                    --enable-pcretest-libreadline           \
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
