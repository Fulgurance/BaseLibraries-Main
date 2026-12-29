class Target < ISM::Software

    def prepare

        super

        replaceFileText(path: "#{sourcePath}/src/core/CLucene/document/DateTools.cpp",
                        text: "#include \"DateTools.h\"",
                        newText: "#include \"DateTools.h\"\n#include <ctime>")
    end

    def configure
        super

        runCmakeCommand(arguments:  "-DCMAKE_INSTALL_PREFIX=/usr    \
                                    -DBUILD_CONTRIBS_LIB=ON         \
                                    #{sourcePath}",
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
