module CLIArgs (ImagesToPdf (..), cmdLineParser) where

import Options.Applicative

data ImagesToPdf = ImagesToPdf FilePath FilePath
    deriving (Show)

cmdLineParser :: IO ImagesToPdf
cmdLineParser =
    execParser $
        info
            (parseCLIArgs <**> helper)
            ( fullDesc
                <> progDesc "take a directory of jpgs and create a pdf"
                <> header "take a directory of jpgs and create a pdf"
            )

parseCLIArgs :: Parser ImagesToPdf
parseCLIArgs =
    ImagesToPdf
        <$> strOption
            ( metavar "<INPUT>"
                <> short 'i'
                <> long "input"
                <> help "directory containing jpgs to collate"
                <> value "."
                <> showDefault
            )
        <*> strOption
            ( metavar "<OUTPUT>"
                <> short 'o'
                <> long "output"
                <> help "destination for pdf"
                <> value "."
                <> showDefault
            )
