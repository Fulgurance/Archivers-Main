class Target < ISM::Software
    
    def prepareInstallation
        super

        makeDirectory("#{builtSoftwareDirectoryPath}#{rootPath}/usr/bin")

        moveFile(   "#{mainWorkDirectoryPath}/makeself.sh",
                    "#{builtSoftwareDirectoryPath}#{rootPath}/usr/bin/makeself")
    end

end
