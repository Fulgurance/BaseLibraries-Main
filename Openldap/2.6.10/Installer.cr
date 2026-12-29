class Target < ISM::Software

    def prepare
        super

        runAutoconfCommand(path: sourcePath)
    end

    def configure
        super

        if option(name: "Server")
            runLocalTool(name: "Configure",
                         arguments: "--prefix=/usr              \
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
                         path: inSourceBuildPath)
        else
            runLocalTool(name: "Configure",
                         arguments: "--prefix=/usr              \
                                     --sysconfdir=/etc           \
                                     --disable-static            \
                                     --enable-dynamic            \
                                     --enable-versioning=yes     \
                                     --disable-debug             \
                                     --disable-slapd",
                         path: inSourceBuildPath)
        end
    end
    
    def build
        super

        runMakeCommand( arguments:  "DESTDIR=#{stagedPath} depend",
                    path:       inSourceBuildPath)

        runMakeCommand( arguments:  "DESTDIR=#{stagedPath}",
                    path:       inSourceBuildPath)
    end
    
    def prepareInstallation
        super

        runMakeCommand( arguments:  "DESTDIR=#{stagedPath} install",
                    path:       inSourceBuildPath)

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
