class Target < ISM::Software
    
    def build
        super

        runMakeCommand( arguments:  "lib",
                    path: inSourceBuildPath)
    end
    
    def prepareInstallation
        super

        createDirectory(path: "#{stagedPath}/usr/include")
        createDirectory(path: "#{stagedPath}/usr/lib")

        copyFile(   path: "#{inSourceBuildPath}/linear.h",
                    targetPath: "#{stagedPath}/usr/include/linear.h")
        copyFile(   path: "#{inSourceBuildPath}/liblinear.so.6",
                    targetPath: "#{stagedPath}/usr/lib/liblinear.so.6")

        createSymlink(   target: "liblinear.so.6",
                    path:   "#{stagedPath}/usr/lib/liblinear.so",
                    type:   :symbolicLinkByOverwrite)
    end

end
