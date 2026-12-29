class Target < ISM::Software

    def configure
        super

        runLocalTool(name: "Bootstrap",
                     arguments: "--prefix=#{stagedPath}usr \
                                 --with-python=\"#{get(variable: "PYTHON")}\"",
                     path: inSourceBuildPath)
    end

    def build
        super

        runLocalTool(name: "B2",
                     arguments: "stage -j#{buildJobs} threading=multi link=shared",
                     path: inSourceBuildPath)
    end

    def prepareInstallation
        super

        runLocalTool(name: "B2",
                     arguments: "install threading=multi link=shared",
                     path: inSourceBuildPath)
    end

end
