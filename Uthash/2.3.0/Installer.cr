class Target < ISM::Software
    
    def prepareInstallation
        super

        createDirectory(path: "#{stagedPath}/usr/include")

        copyFile(   path: "#{buildPath}/include/*",
                    targetPath: "#{stagedPath}/usr/include/")
    end

end
