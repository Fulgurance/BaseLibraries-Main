class Target < ISM::Software

    def configure
        super

        # Use the selected interpreter's headers and install its bindings in the same prefix.
        python = ISM::PythonDependency.new(software: @information)
        pythonLibraryDirectory = File.dirname(File.dirname(python.sitePackagesDirectory))

        configureSource(arguments:  "--prefix=/usr              \
                                     --disable-static            \
                                     --with-python               \
                                     --with-python-sys-prefix    \
                                     --disable-doc",
                        path:       buildDirectoryPath,
                        environment: {"PYTHON" => python.executable,
                                      "PKG_CONFIG_PATH" => "#{pythonLibraryDirectory}/pkgconfig${PKG_CONFIG_PATH:+:$PKG_CONFIG_PATH}"})
    end

    def build
        super

        makeSource(path: buildDirectoryPath)
    end
    
    def prepareInstallation
        super

        makeSource( arguments:  "DESTDIR=#{builtSoftwareDirectoryPath}/#{Ism.settings.rootPath} install",
                    path:       buildDirectoryPath)
    end

end
