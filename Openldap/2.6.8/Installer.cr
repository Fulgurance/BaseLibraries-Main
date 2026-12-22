class Target < ISM::Software

    def prepare
        super

        runAutoconfCommand(path: buildPath)
    end

    def configure
        super

        if option(name: "Server")
            runConfigureCommand(arguments:  "--prefix=/usr              \
                                        --sysconfdir=/etc           \
                                        --localstatedir=/var        \
                                        --libexecdir=/usr/lib       \
                                        --disable-static            \
                                        --enable-versioning=yes     \
                                        --disable-debug             \
                                        --with-tls=openssl          \
                                        --with-cyrus-sasl           \
                                        --without-systemd           \
                                        --enable-dynamic            \
                                        --enable-crypt              \
                                        --enable-spasswd            \
                                        --enable-slapd              \
                                        --enable-modules            \
                                        --enable-rlookups           \
                                        --enable-backends=mod       \
                                        --disable-sql               \
                                        --disable-wt                \
                                        --enable-overlays=mod",
                            path:       buildPath)
        else
            runConfigureCommand(arguments:  "--prefix=/usr              \
                                        --sysconfdir=/etc           \
                                        --disable-static            \
                                        --enable-dynamic            \
                                        --enable-versioning=yes     \
                                        --disable-debug             \
                                        --disable-slapd",
                            path:       buildPath)
        end
    end
    
    def build
        super

        runMakeCommand( arguments:  "DESTDIR=#{stagedPath} depend",
                    path:       buildPath)

        runMakeCommand( arguments:  "DESTDIR=#{stagedPath}",
                    path:       buildPath)
    end
    
    def prepareInstallation
        super

        runMakeCommand( arguments:  "DESTDIR=#{stagedPath} install",
                    path:       buildPath)

        if option(name: "Server")
            createDirectory(path: "#{stagedPath}/var/lib/openldap")
            createDirectory(path: "#{stagedPath}/etc/openldap/slapd.d")

            replaceFileText(path:       "#{stagedPath}/etc/openldap/slapd.conf",
                            text:       ".la",
                            newText:    ".so")

            replaceFileText(path:       "#{stagedPath}/etc/openldap/slapd.ldif",
                            text:       ".la",
                            newText:    ".so")

            replaceFileText(path:       "#{stagedPath}/etc/openldap/slapd.conf.default}",
                            text:       ".la",
                            newText:    ".so")

            replaceFileText(path:       "#{stagedPath}/etc/openldap/slapd.ldif.default}",
                            text:       ".la",
                            newText:    ".so")
        end
    end

end
