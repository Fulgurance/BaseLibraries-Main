class Target < ISM::Software

    def configure
        super

        runCmakeCommand(arguments:  "-DCMAKE_INSTALL_PREFIX=/usr         \
                                    -DCMAKE_INSTALL_LIBDIR=lib          \
                                    -DCMAKE_BUILD_TYPE=Release          \
                                    -DBUILD_TESTS=OFF                   \
                                    -DBUILD_CLI=OFF                     \
                                    -DUSE_SSH=OFF                       \
                                    -DUSE_HTTPS=OpenSSL                 \
                                    -DUSE_GSSAPI=OFF                    \
                                    -DREGEX_BACKEND=pcre2               \
                                    -DUSE_SHA1=CollisionDetection       \
                                    -DUSE_NTLMCLIENT=OFF                \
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
