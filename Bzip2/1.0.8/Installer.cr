class Target < ISM::Software

    def prepare
        super

        fileReplaceText(path:       "#{buildDirectoryPath}/Makefile",
                        text:       "ln -s -f $(PREFIX)/bin/",
                        newText:    "ln -s -f ")

        fileReplaceText(path:       "#{buildDirectoryPath}/Makefile",
                        text:       "$(PREFIX)/man",
                        newText:    "$(PREFIX)/share/man")

        makeSource( arguments:  "-f Makefile-libbz2_so",
                    path:       buildDirectoryPath)

        makeSource( arguments:  "clean",
                    path:       buildDirectoryPath)
    end

    def build
        super

        makeSource(path: buildDirectoryPath)
    end

    def prepareInstallation
        super

        makeSource( arguments:  "PREFIX=#{builtSoftwareDirectoryPath}#{rootPath}/usr install",
                    path:       buildDirectoryPath)

        copyFile(   "#{buildDirectoryPath}/libbz2.so.*",
                    "#{builtSoftwareDirectoryPath}/#{rootPath}/usr/lib")

        copyFile(   "#{buildDirectoryPath}/bzip2-shared",
                    "#{builtSoftwareDirectoryPath}/#{rootPath}/usr/bin/bzip2")

        deleteFile("#{builtSoftwareDirectoryPath}/#{rootPath}/usr/lib/libbz2.a")
        deleteFile("#{builtSoftwareDirectoryPath}/#{rootPath}/usr/bin/bzcat")
        deleteFile("#{builtSoftwareDirectoryPath}/#{rootPath}/usr/bin/bunzip2")

        makeLink(   target: "libbz2.so.1.0.8",
                    path:   "#{builtSoftwareDirectoryPath}#{rootPath}/usr/lib/libbz2.so",
                    type:   :symbolicLink)

        makeLink(   target: "bzip2",
                    path:   "#{builtSoftwareDirectoryPath}#{rootPath}/usr/bin/bzcat",
                    type:   :symbolicLinkByOverwrite)

        makeLink(   target: "bzip2",
                    path:   "#{builtSoftwareDirectoryPath}#{rootPath}/usr/bin/bunzip2",
                    type:   :symbolicLinkByOverwrite)
    end

end
