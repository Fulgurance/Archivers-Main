class Target < ISM::Software

    def prepare
        super

        deleteFileLine(path: "#{buildPath}/install.sh",lineNumber: 162)
        deleteFileLine(path: "#{buildPath}/install.sh",lineNumber: 162)
        deleteFileLine(path: "#{buildPath}/install.sh",lineNumber: 162)

        replaceFileTextAtLine(path:       "#{buildPath}CPP/7zip/Common/StreamObjects.cpp",
                                    text:       "return E_FAIL;",
                                    newText:    "if(_buffer == nullptr || _size == _pos) return E_FAIL;\nreturn E_FAIL;",
                                    lineNumber: 161)
    end

    def build
        super

        runMakeCommand( arguments:  "all3",
                    path:       buildPath)
    end

    def prepareInstallation
        super

        runMakeCommand( arguments:  "DEST_DIR=#{stagedPath} DEST_HOME=/usr DEST_MAN=/usr/share/man DEST_SHARE_DOC=/usr/share/doc/#{versionName} install",
                    path:       buildPath)
    end

end
