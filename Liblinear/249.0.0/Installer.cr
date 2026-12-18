class Target < ISM::Software
    
    def build
        super

        makeSource( arguments:  "lib",
                    path: buildDirectoryPath)
    end
    
    def prepareInstallation
        super

        makeDirectory("#{builtSoftwareDirectoryPath}#{rootPath}/usr/include")
        makeDirectory("#{builtSoftwareDirectoryPath}#{rootPath}/usr/lib")

        copyFile(   "#{buildDirectoryPath}/linear.h",
                    "#{builtSoftwareDirectoryPath}#{rootPath}/usr/include/linear.h")
        copyFile(   "#{buildDirectoryPath}/liblinear.so.6",
                    "#{builtSoftwareDirectoryPath}#{rootPath}/usr/lib/liblinear.so.6")

        makeLink(   target: "liblinear.so.6",
                    path:   "#{builtSoftwareDirectoryPath}#{rootPath}/usr/lib/liblinear.so",
                    type:   :symbolicLinkByOverwrite)
    end

end
