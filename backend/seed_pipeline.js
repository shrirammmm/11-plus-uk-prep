require('dotenv').config();
const fs = require('fs');
const path = require('path');
const csv = require('csv-parser');
const db = require('./db');

// --- DATA SCRUBBERS & TRANSLATORS ---

// 1. Safe Number Converter (Prevents empty strings from crashing integer columns)
const parseNum = (v) => {
    if (v === undefined || v === null || v === '') return null;
    const num = parseInt(v.toString().trim(), 10);
    return isNaN(num) ? null : num;
};

// 2. Safe Boolean Converter
const parseBool = (v) => {
    if (!v) return false;
    const cleanV = v.toString().trim().toUpperCase();
    return cleanV === 'TRUE' || cleanV === '1';
};

// 3. Safe String Converter (Converts empty fields to true NULLs)
const parseStr = (v) => {
    if (v === undefined || v === null) return null;
    const cleanV = v.toString().trim();
    return cleanV === '' ? null : cleanV;
};

// 4. Difficulty Translator ("Easy" -> 1)
const parseDifficulty = (v) => {
    if (!v) return 1;
    const cleanV = v.toString().trim().toLowerCase();
    if (cleanV === 'easy') return 1;
    if (cleanV === 'medium') return 2;
    if (cleanV === 'hard') return 3;
    return parseNum(v) || 1; 
};

// 5. Display Order Translator ("A" -> 1)
const parseOrder = (v) => {
    if (!v) return 1;
    const cleanV = v.toString().trim().toUpperCase();
    if (cleanV === 'A') return 1;
    if (cleanV === 'B') return 2;
    if (cleanV === 'C') return 3;
    if (cleanV === 'D') return 4;
    if (cleanV === 'E') return 5;
    return parseNum(v) || 1;
};

// --- FILE READER ENGINE ---
const parseCSV = (fileName) => {
    const filePath = path.join(__dirname, '..', 'db', fileName);
    return new Promise((resolve, reject) => {
        const results = [];
        if (!fs.existsSync(filePath)) {
            console.log(`⚠️ Warning: ${fileName} not found. Skipping.`);
            return resolve([]);
        }
        fs.createReadStream(filePath)
            // The mapHeaders function scrubs hidden Windows Notepad characters (BOM)
            .pipe(csv({
                mapHeaders: ({ header }) => header.trim().replace(/^[\u200B-\u200D\uFEFF]/g, ''),
                mapValues: ({ value }) => (typeof value === 'string' ? value.trim() : value)
            }))
            .on('data', (data) => results.push(data))
            .on('end', () => resolve(results))
            .on('error', (error) => reject(error));
    });
};

// --- THE INJECTION PIPELINE ---
const runPipeline = async () => {
    console.log("🚀 Starting Industrial Database Injection...");

    try {
        // 1. SUBJECTS
        const subjects = await parseCSV('subjects.txt');
        console.log(`📚 Injecting ${subjects.length} Subjects...`);
        for (const row of subjects) {
            await db.query(
                `INSERT INTO subjects (id, name) VALUES ($1, $2) ON CONFLICT (id) DO UPDATE SET name = EXCLUDED.name`,
                [parseNum(row.id), parseStr(row.name)]
            );
        }

        // 2. TOPICS
        const topics = await parseCSV('topics.txt');
        console.log(`📑 Injecting ${topics.length} Topics...`);
        for (const row of topics) {
            await db.query(
                `INSERT INTO topics (id, subject_id, name) VALUES ($1, $2, $3) ON CONFLICT (id) DO NOTHING`,
                [parseNum(row.id), parseNum(row.subject_id), parseStr(row.name)]
            );
        }

        // 3. SUBTOPICS
        const subtopics = await parseCSV('subtopics.txt');
        console.log(`📋 Injecting ${subtopics.length} Subtopics...`);
        for (const row of subtopics) {
            await db.query(
                `INSERT INTO subtopics (id, topic_id, name) VALUES ($1, $2, $3) ON CONFLICT (id) DO NOTHING`,
                [parseNum(row.id), parseNum(row.topic_id), parseStr(row.name)]
            );
        }

        // 4. QUESTIONS
        const questions = await parseCSV('questions.txt');
        console.log(`❓ Injecting ${questions.length} Questions...`);
        for (const row of questions) {
            await db.query(
                `INSERT INTO questions (id, subtopic_id, question_text, explanation, difficulty_level, ui_type, image_description, is_active, source_reference, hint) 
                 VALUES ($1, $2, $3, $4, $5, $6, $7, $8, $9, $10) ON CONFLICT (id) DO NOTHING`,
                [
                    parseNum(row.id), 
                    parseNum(row.subtopic_id), 
                    parseStr(row.question_text), 
                    parseStr(row.explanation), 
                    parseDifficulty(row.difficulty_level), 
                    parseStr(row.ui_type), 
                    parseStr(row.image_description), 
                    parseBool(row.is_active), 
                    parseStr(row.source_reference), 
                    parseStr(row.hint)
                ]
            );
        }

        // 5. OPTIONS
        const options = await parseCSV('questions_options.txt');
        console.log(`🔘 Injecting ${options.length} Options...`);
        for (const row of options) {
            await db.query(
                `INSERT INTO question_options (id, question_id, option_text, is_correct, display_order) 
                 VALUES ($1, $2, $3, $4, $5) ON CONFLICT (id) DO NOTHING`,
                [
                    parseNum(row.id), 
                    parseNum(row.question_id), 
                    parseStr(row.option_text), 
                    parseBool(row.is_correct), 
                    parseOrder(row.display_order)
                ]
            );
        }

        console.log("✅ PIPELINE COMPLETE! 100% of data successfully scrubbed and injected.");
        process.exit(0); 

    } catch (error) {
        console.error("❌ PIPELINE FAILED:", error);
        process.exit(1);
    }
};

runPipeline();