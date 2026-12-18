class Target < ISM::Software

    def configure
        super

        runFile(file:       "bootstrap.sh",
                arguments:  "--prefix=#{builtSoftwareDirectoryPath}#{rootPath}usr \
                            --with-python=\"${PYTHON}\"",
                path:       buildDirectoryPath)
    end

    def build
        super

        runFile(file:       "b2",
                arguments:  "stage #{makeOptions} threading=multi link=shared",
                path:       buildDirectoryPath)
    end

    def prepareInstallation
        super

        runFile(file:       "b2",
                arguments:  "install threading=multi link=shared",
                path:       buildDirectoryPath)
    end

end
