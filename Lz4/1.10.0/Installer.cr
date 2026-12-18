class Target < ISM::Software
    
    def build
        super

        makeSource( arguments:  "PREFIX=/usr",
                    path:       buildDirectoryPath)
    end
    
    def prepareInstallation
        super

        makeSource( arguments:  "DESTDIR=#{builtSoftwareDirectoryPath}/#{rootPath} PREFIX=/usr install",
                    path:       buildDirectoryPath)
    end

end
