class Target < ISM::Software

    def build
        super

        runMakeCommand(arguments: "-C src LIBDIR=/usr/lib", path: inSourceBuildPath)
    end

    def prepareInstallation
        super

        runMakeCommand(arguments: "-C src LIBDIR=/usr/lib DESTDIR=#{stagedPath} install", path: inSourceBuildPath)
    end

end
