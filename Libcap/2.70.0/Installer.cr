class Target < ISM::Software

    def build
        super

        makeSource( arguments:  "prefix=/usr lib=lib",
                    path:       buildDirectoryPath)
    end

    def prepareInstallation
        super

        makeSource( arguments:  "prefix=#{builtSoftwareDirectoryPath}/#{rootPath}usr lib=lib install",
                    path:       buildDirectoryPath)
    end

end
