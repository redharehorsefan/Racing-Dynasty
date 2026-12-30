# Working source

`src/app.js` and `src/style.css` are the working source. `./build.sh` (needs bun and python3) rebuilds `www/index.html`, which is what the APK build packages.

`src/app.js` is the formatted bundle of the game (engine and screens in one file), so local names are short. Search by the text shown on screen or by property names (`record`, `damsire`, `plans`), which are unchanged.
