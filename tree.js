const fs = require('fs');
const path = require('path');

function printTree(dir, prefix = '') {
    const skip = ['node_modules', '.git', '.gemini', 'package-lock.json', '.DS_Store', 'dist', 'build', 'tree.js', 'tree_output.txt'];
    let files;
    try {
        files = fs.readdirSync(dir);
    } catch (e) {
        return;
    }

    // Sort files: directories first, then files
    files.sort((a, b) => {
        const aIsDir = fs.statSync(path.join(dir, a)).isDirectory();
        const bIsDir = fs.statSync(path.join(dir, b)).isDirectory();
        if (aIsDir && !bIsDir) return -1;
        if (!aIsDir && bIsDir) return 1;
        return a.localeCompare(b);
    });

    files.forEach((file, index) => {
        if (skip.includes(file)) return;
        const filePath = path.join(dir, file);
        let stat;
        try { stat = fs.statSync(filePath); } catch (e) { return; }

        const isLastContext = skip.includes(files[files.length - 1]) ? true : false;
        // to simplify, just use index logic
        const remainingFiles = files.slice(index + 1).filter(f => !skip.includes(f));
        const isLast = remainingFiles.length === 0;

        console.log(`${prefix}${isLast ? '\\--- ' : '+--- '}${file}`);

        if (stat.isDirectory()) {
            printTree(filePath, prefix + (isLast ? '     ' : '|    '));
        }
    });
}
console.log('test_schema/');
printTree('.');
