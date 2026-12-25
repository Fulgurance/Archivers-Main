class Target < ISM::Software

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
