MOVESCOPE — local prototype 0.1
1. Extract the ZIP. Open PowerShell in the extracted MoveScope folder.
2. Run: powershell -ExecutionPolicy Bypass -File .\setup-engines.ps1
3. Run: python -m http.server 8000
4. Open http://localhost:8000 in Chrome or Edge.
Internet is required for engine setup and for the chess.js CDN module.
Try Sample game, then Review game. Use depth 10 for faster tests.
This prototype uses real UCI engine output, not simulated scores. It includes PGN/FEN, PGN upload, move navigation, flip, evaluation graph, and simple centipawn classifications. Opening recognition is a small demonstration dictionary, not a full book. No accuracy, brilliant detection, online imports or simultaneous engine comparison yet. Board is a game viewer, not free-play editor.
Engine download and browser integration could not be tested in the creation environment (network unavailable). The setup script discovers filenames from jsDelivr; engine availability and compatibility must be verified locally. If setup fails, share the error. Do not deploy publicly until tested and GPL distribution requirements (including corresponding engine source and notices) are fulfilled. Engine source: https://github.com/nmrugg/stockfish.js ; chess.js: https://github.com/jhlywa/chess.js (BSD-2-Clause).
