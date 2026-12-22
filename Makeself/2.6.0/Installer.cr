class Target < ISM::Software
    
    def prepareInstallation
        super

        createDirectory(path: "#{stagedPath}/usr/bin")

        moveFile(   path: "#{sourcePath}/makeself.sh",
                    newPath: "#{stagedPath}/usr/bin/makeself")
    end

end
