class Target < ISM::Software

    def build
        super

        runMakeCommand(path: "#{inSourceBuildPath}/libraries/liblmdb")

        replaceFileText(path:       "#{inSourceBuildPath}/libraries/liblmdb/Makefile",
                        text:       "liblmdb.a",
                        newText:    "")
    end
    
    def prepareInstallation
        super

        runMakeCommand( arguments:  "prefix=/usr DESTDIR=#{stagedPath} install",
                    path:       "#{inSourceBuildPath}/libraries/liblmdb")
    end

end
