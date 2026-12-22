class Target < ISM::Software

    def prepare
        super

        replaceFileText(path:       "#{buildPath}/Makefile",
                        text:       "ln -s -f $(PREFIX)/bin/",
                        newText:    "ln -s -f ")

        replaceFileText(path:       "#{buildPath}/Makefile",
                        text:       "$(PREFIX)/man",
                        newText:    "$(PREFIX)/share/man")
    end

    def build
        super

        runMakeCommand( arguments:  "-f Makefile-libbz2_so",
                    path:       buildPath)

        runMakeCommand( arguments:  "clean",
                    path:       buildPath)

        runMakeCommand(path: buildPath)
    end

    def prepareInstallation
        super

        runMakeCommand( arguments:  "PREFIX=#{stagedPath}/usr install",
                    path:       buildPath)

        copyFile(   path: "#{buildPath}/libbz2.so.*",
                    targetPath: "#{stagedPath}/usr/lib")

        copyFile(   path: "#{buildPath}/bzip2-shared",
                    targetPath: "#{stagedPath}/usr/bin/bzip2")

        deleteFile(path: "#{stagedPath}/usr/lib/libbz2.a")
        deleteFile(path: "#{stagedPath}/usr/bin/bzcat")
        deleteFile(path: "#{stagedPath}/usr/bin/bunzip2")

        createSymlink(   target: "libbz2.so.1.0.8",
                    path:   "#{stagedPath}/usr/lib/libbz2.so",
                    type:   :symbolicLink)

        createSymlink(   target: "bzip2",
                    path:   "#{stagedPath}/usr/bin/bzcat",
                    type:   :symbolicLinkByOverwrite)

        createSymlink(   target: "bzip2",
                    path:   "#{stagedPath}/usr/bin/bunzip2",
                    type:   :symbolicLinkByOverwrite)
    end

end
