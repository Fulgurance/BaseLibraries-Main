class Target < ISM::Software
    
    def prepareInstallation
        super

        makeDirectory("#{builtSoftwareDirectoryPath}#{rootPath}/usr/include")

        copyFile(   "#{buildDirectoryPath}/include/*",
                    "#{builtSoftwareDirectoryPath}#{rootPath}/usr/include/")
    end

end
