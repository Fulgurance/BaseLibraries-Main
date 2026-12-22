class Target < ISM::Software

    def prepare
        @buildDirectory = true
        @buildDirectoryNames["MainBuild"] = "libraries/liblmdb/"
        super
    end

    def build
        super

        runMakeCommand(path: buildPath)

        replaceFileText(path:       "#{buildPath}Makefile",
                        text:       "liblmdb.a",
                        newText:    "")
    end
    
    def prepareInstallation
        super

        runMakeCommand( arguments:  "prefix=/usr DESTDIR=#{stagedPath} install",
                    path:       buildPath)
    end

end
