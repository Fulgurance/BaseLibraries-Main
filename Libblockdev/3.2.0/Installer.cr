class Target < ISM::Software

    def configure
        super

        runLocalTool(name: "Configure",
                     arguments: "--prefix=/usr                                                  \
                                 --sysconfdir=/etc                                               \
                                 --with-python3                                                  \
                                 #{option(name: "Volume-Key") ? "--with-escrow" : "--without-escrow"}  \
                                 --without-gtk-doc                                               \
                                 #{option(name: "Parted") ? "--with-lvm" : "--without-lvm"}            \
                                 #{option(name: "Parted") ? "--with-lvm_dbus" : "--without-lvm_dbus"}  \
                                 --without-nvdimm                                                \
                                 #{option(name: "Parted") ? "--with-tools" : "--without-tools"}        \
                                 --enable-introspection=#{option(name: "Gobject-Introspection") ? "yes" : "no"}",
                     path: inSourceBuildPath)
    end

    def build
        super

        runMakeCommand(path: inSourceBuildPath)
    end

    def prepareInstallation
        super

        runMakeCommand( arguments:  "DESTDIR=#{stagedPath} install",
                    path:       inSourceBuildPath)
    end

end
