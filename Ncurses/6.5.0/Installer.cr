class Target < ISM::Software
    
    def prepare
        if option(name: "Pass1")
            super

            runLocalTool(name: "Configure",
                         path: buildPath)

            runMakeCommand( arguments:  "-C include",
                        path:       buildPath)

            runMakeCommand( arguments:  "-C progs tic",
                        path:       buildPath)
        else
            super
        end
    end

    def configure
        super

        if option(name: "Pass1")
            runLocalTool(name: "Configure",
                         arguments: "--prefix=/usr                                                  \
                                     --host=#{targetTriplet}                             \
                                     --build=#{getLocalToolOutput(name: "ConfigGuess")}                                    \
                                     --mandir=/usr/share/man                                         \
                                     --with-manpage-format=normal                                    \
                                     --with-shared                                                   \
                                     --without-normal                                                \
                                     --with-cxx-shared                                               \
                                     --without-debug                                                 \
                                     --without-ada                                                   \
                                     --disable-stripping                                             \
                                     --enable-widec",
                         path: (option(name: "Pass1") ? buildPath : inSourceBuildPath),
                         environment: {"CFLAGS" => "-std=gnu17"})
        else
            runLocalTool(name: "Configure",
                         arguments: "--prefix=/usr          \
                                     --mandir=/usr/share/man \
                                     --with-shared           \
                                     --without-debug         \
                                     --without-normal        \
                                     --with-cxx-shared       \
                                     --enable-pc-files       \
                                     --enable-widec          \
                                     --with-pkg-config-libdir=/usr/lib/pkgconfig",
                         path: (option(name: "Pass1") ? buildPath : inSourceBuildPath),
                         environment: {"CFLAGS" => "-std=gnu17"})
        end
    end
    
    def build
        super

        runMakeCommand(path: (option(name: "Pass1") ? buildPath : inSourceBuildPath))
    end
    
    def prepareInstallation
        super

        runMakeCommand( arguments:  "DESTDIR=#{stagedPath} install",
                    path:       (option(name: "Pass1") ? buildPath : inSourceBuildPath))

        if option(name: "Pass1")
            writeFile( path: "#{stagedPath}usr/lib/libncurses.so",
                            data: "INPUT(-lncursesw)")
        else
            writeFile( path: "#{stagedPath}usr/lib/libncurses.so",
                            data: "INPUT(-lncursesw)")

            writeFile( path: "#{stagedPath}usr/lib/libform.so",
                            data: "INPUT(-lformw)")

            writeFile( path: "#{stagedPath}usr/lib/libpanel.so",
                            data: "INPUT(-lpanelw)")

            writeFile( path: "#{stagedPath}usr/lib/libmenu.so",
                            data: "INPUT(-lmenuw)")

            writeFile( path: "#{stagedPath}usr/lib/libcursesw.so",
                            data: "INPUT(-lncursesw)")
        end

        if !option(name: "Pass1")
            createSymlink(   target: "ncursesw.pc",
                        path:   "#{stagedPath}usr/lib/pkgconfig/ncurses.pc",
                        type:   :symbolicLinkByOverwrite)

            createSymlink(   target: "formw.pc",
                        path:   "#{stagedPath}usr/lib/pkgconfig/form.pc",
                        type:   :symbolicLinkByOverwrite)

            createSymlink(   target: "panelw.pc",
                        path:   "#{stagedPath}usr/lib/pkgconfig/panel.pc",
                        type:   :symbolicLinkByOverwrite)

            createSymlink(   target: "menuw.pc",
                        path:   "#{stagedPath}usr/lib/pkgconfig/menu.pc",
                        type:   :symbolicLinkByOverwrite)

            createSymlink(   target: "libncurses.so",
                        path:   "#{stagedPath}usr/lib/libcurses.so",
                        type:   :symbolicLinkByOverwrite)
        end
    end

end
