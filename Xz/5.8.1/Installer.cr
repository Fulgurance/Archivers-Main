class Target < ISM::Software

    def configure
        super

        if option("Pass1")
            configureSource(arguments:  "--prefix=/usr                                                  \
                                        --host=#{chrootSystemTarget}                             \
                                        --build=$(build-aux/config.guess)                               \
                                        --disable-static                                                \
                                        --disable-doc",
                            path:       buildDirectoryPath)
        else
            configureSource(arguments:  "--prefix=/usr                          \
                                        --disable-static                        \
                                        --disable-doc",
                            path:       buildDirectoryPath)
        end
    end

    def build
        super

        makeSource(path: buildDirectoryPath)
    end

    def prepareInstallation
        super

        makeSource( arguments:   "DESTDIR=#{builtSoftwareDirectoryPath}#{rootPath} install",
                    path:       buildDirectoryPath)

        if option("Pass1")
            deleteFile("#{builtSoftwareDirectoryPath}#{rootPath}/usr/lib/liblzma.la")
        end
    end

end
