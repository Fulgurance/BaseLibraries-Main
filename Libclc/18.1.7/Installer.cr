class Target < ISM::Software

    def configure
        super

        runCmakeCommand(arguments:  "-DCMAKE_INSTALL_PREFIX=/usr                                                        \
                                    -DCMAKE_BUILD_TYPE=Release                                                          \
                                    -DLLVM_SPIRV=/usr                                                                   \
                                    -DLIBCLC_TARGETS_TO_BUILD=\"nvptx--,nvptx64--,nvptx--nvidiacl,nvptx64--nvidiacl,spirv-mesa3d-,spirv64-mesa3d-\"   \
                                    -G Ninja #{sourcePath}",
                        path:       buildPath)
    end

    def build
        super

        runNinjaCommand(path: buildPath)
    end

    def prepareInstallation
        super

        runNinjaCommand(arguments:      "install",
                        path:           buildPath,
                        environment:    {"DESTDIR" => "#{stagedPath}"})
    end

end
