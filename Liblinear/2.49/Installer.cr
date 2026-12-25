class Target < ISM::Software
    
    def build
        super

        runMakeCommand( arguments:  "lib",
                    path: buildPath)
    end
    
    def prepareInstallation
        super

        createDirectory(path: "#{stagedPath}/usr/include")
        createDirectory(path: "#{stagedPath}/usr/lib")

        copyFile(   path: "#{buildPath}/linear.h",
                    targetPath: "#{stagedPath}/usr/include/linear.h")
        copyFile(   path: "#{buildPath}/liblinear.so.6",
                    targetPath: "#{stagedPath}/usr/lib/liblinear.so.6")

        createSymlink(   target: "liblinear.so.6",
                    path:   "#{stagedPath}/usr/lib/liblinear.so",
                    type:   :symbolicLinkByOverwrite)
    end

end
