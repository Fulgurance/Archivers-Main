class Target < ISM::Software

    def build
        super

        runMakeCommand( arguments:  "prefix=/usr",
                    path:       buildPath)
    end

    def prepareInstallation
        super

        runMakeCommand( arguments:  "prefix=/usr DESTDIR=#{stagedPath} install",
                    path:       buildPath)

        deleteFile(path: "#{stagedPath}/usr/lib/libzstd.a")
    end

end
