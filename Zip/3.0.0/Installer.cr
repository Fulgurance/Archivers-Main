class Target < ISM::Software
    
    def build
        super

        runMakeCommand( arguments:   "-f unix/Makefile generic CC=\"gcc -std=gnu89\"",
                    path:       buildPath)
    end
    
    def prepareInstallation
        super

        runMakeCommand( arguments:   "prefix=#{stagedPath}/usr MANDIR=#{stagedPath}/usr/share/man/man1 -f unix/Makefile install",
                    path:       buildPath)
    end

end
