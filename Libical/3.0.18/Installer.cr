class Target < ISM::Software

    def prepare
        @buildDirectory = true
        super
    end

    def configure
        super

        runCmakeCommand(arguments:  "-DCMAKE_INSTALL_PREFIX=/usr    \
                                    -DCMAKE_BUILD_TYPE=Release      \
                                    -DSHARED_ONLY=yes               \
                                    -DICAL_BUILD_DOCS=false         \
                                    -DGOBJECT_INTROSPECTION=false   \
                                    -DICAL_GLIB=false               \
                                    -DICAL_GLIB_VAPI=false          \
                                    -DENABLE_GTK_DOC=false          \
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
