module Main where

import CLIArgs
import Options.Applicative
import System.Directory
import System.Exit

getImageFiles :: ImagesToPdf -> IO [FilePath]
getImageFiles (ImagesToPdf i o) = listDirectory i

getJpgs :: FilePath -> IO [FilePath]
getJpgs path = do
    listDirectory path

makeFileName :: ImagesToPdf -> FilePath
makeFileName = undefined

makePdf :: [FilePath] -> FilePath -> IO ExitCode
makePdf inputs ouput = undefined

data Dirs = Dirs
    { inputDir :: FilePath
    , outputDir :: FilePath
    , tempDir :: FilePath
    }
    deriving (Show)

main :: IO ()
main = do
    p <- cmdLineParser
    imgs <- getImageFiles p
    exit <- makePdf imgs (makeFileName p)
    case exit of
        ExitSuccess -> pure ()
        ExitFailure _ -> pure ()
