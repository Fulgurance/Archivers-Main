class Target < ISM::Software
    
    def build
        super

        makeSource( arguments:  "-f makefile",
                    path:       buildDirectoryPath)
    end
    
    def prepareInstallation
        super

        makeDirectory("#{builtSoftwareDirectoryPath}#{rootPath}/usr/bin")

        moveFile(   "#{mainWorkDirectoryPath}unrar",
                    "#{builtSoftwareDirectoryPath}#{rootPath}/usr/bin/unrar")
    end

end
