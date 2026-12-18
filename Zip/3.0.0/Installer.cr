class Target < ISM::Software
    
    def build
        super

        makeSource( arguments:   "-f unix/Makefile generic CC=\"gcc -std=gnu89\"",
                    path:       buildDirectoryPath)
    end
    
    def prepareInstallation
        super

        makeSource( arguments:   "prefix=#{builtSoftwareDirectoryPath}#{rootPath}/usr MANDIR=#{builtSoftwareDirectoryPath}#{rootPath}/usr/share/man/man1 -f unix/Makefile install",
                    path:       buildDirectoryPath)
    end

end
