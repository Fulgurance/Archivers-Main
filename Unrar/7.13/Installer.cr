class Target < ISM::Software
    
    def build
        super

        runMakeCommand( arguments:  "-f makefile",
                    path:       buildPath)
    end
    
    def prepareInstallation
        super

        createDirectory(path: "#{stagedPath}/usr/bin")

        moveFile(   path: "#{sourcePath}/unrar",
                    newPath: "#{stagedPath}/usr/bin/unrar")
    end

end
