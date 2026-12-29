class Target < ISM::Software

    def configure
        super

        runMesonCommand(arguments:  "setup --wrap-mode=nofallback --reconfigure        \
                                    -Dauto_features=disabled    \
                                    --prefix=/usr               \
                                    --buildtype=release         \
                                    -Dlibdbus=auto              \
                                    #{sourcePath}",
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
