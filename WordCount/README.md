# WordCount 

This project is a Swift implementation of the classic Unix `wc` (word count) utility. It is build as a solution to the [wc challenge](https://codingchallenges.fyi/challenges/challenge-wc) from the [Coding Challenge](https://codingchallenges.fyi) series.

The `wc` tool counts the number of bytes, words, lines, and characters from a given file or directly from provided content.

## Features
* Count bytes (-c)
* Count lines (-l)
* Count words (-w)
* Count characters (-m)
* Accepts file input
* Default to `lines`, `words`, and `bytes` when no option are suplied

## Instalation
1. Clone this repository.
```
https://github.com/nazaralwi/CodingChallengesSolution.git
```
2. Navigate to the `/WordCount` directory
```
cd CodingChallengesSolution/WordCount
```
3. Build and run using Swift Package Manager
```
swift build
```

## Usage
### Basic Usage
```
swift run WordCount <file_path>
```

If no flag is provided, the tool returns the count of lines, words, and bytes.

## Flag/Parameters
| Flag  | Description |
| --    | --          | 
| `-c`  | Count number of bytes |
| `-l`  | Count number of lines |
| `-w`  | Count number of words |
| `-m`  | Count number of characters |
| `<file>` | The file to be parsed |

Count lines, words, and bytes in a file (default behavior):
```
swift run WordCount test_file.txt
```

Use input from another command:
```
cat test_file.txt | swift run WordCount -l
```

## Running Tests
```
swift test
```