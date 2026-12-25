class Target < ISM::Software

    def prepare
        @buildDirectory = true
        super
    end

    def configure
        super

        runCmakeCommand(arguments:  "-DCMAKE_INSTALL_PREFIX=/usr    \
                                    -DCMAKE_BUILD_TYPE=Release      \
                                    -DSPIRV_WERROR=OFF              \
                                    -DBUILD_SHARED_LIBS=ON          \
                                    -DSPIRV_TOOLS_BUILD_STATIC=OFF  \
                                    -DSPIRV-Headers_SOURCE_DIR=/usr \
                                    -G Ninja ..",
                        path:       buildPath)
    end

    def build
        super

        runNinjaCommand(path: buildPath)
    end

    def prepareInstallation
        super

        runNinjaCommand(arguments:      "install",
                        path:           buildPath,
                        environment:    {"DESTDIR" => "#{stagedPath}"})
    end

end
