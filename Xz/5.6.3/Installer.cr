class Target < ISM::Software

    def configure
        super

        if option(name: "Pass1")
            runLocalTool(name: "Configure",
                         arguments: "--prefix=/usr                                                  \
                                     --host=#{chrootSystemTarget}                             \
                                     --build=#{getLocalToolOutput(name: "ConfigGuess")}                               \
                                     --disable-static                                                \
                                     --disable-doc",
                         path: buildPath)
        else
            runLocalTool(name: "Configure",
                         arguments: "--prefix=/usr                          \
                                     --disable-static                        \
                                     --disable-doc",
                         path: buildPath)
        end
    end

    def build
        super

        runMakeCommand(path: buildPath)
    end

    def prepareInstallation
        super

        runMakeCommand( arguments:   "DESTDIR=#{stagedPath} install",
                    path:       buildPath)

        if option(name: "Pass1")
            deleteFile(path: "#{stagedPath}/usr/lib/liblzma.la")
        end
    end

end
