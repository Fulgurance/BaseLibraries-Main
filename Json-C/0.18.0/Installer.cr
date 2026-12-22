class Target < ISM::Software

    def prepare
        @buildDirectory = true
        super
    end

    def configure
        super

        runCmakeCommand(arguments:  "-DCMAKE_INSTALL_PREFIX=/usr        \
                                    -DCMAKE_BUILD_TYPE=Release          \
                                    -DBUILD_STATIC_LIBS=OFF             \
                                    -DCMAKE_POLICY_VERSION_MINIMUM=3.5  \
                                    ..",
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
