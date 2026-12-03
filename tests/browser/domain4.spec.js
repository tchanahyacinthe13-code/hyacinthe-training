const { test, expect } = require("@playwright/test");
const fs = require("node:fs");
const path = require("node:path");
const script = fs.readFileSync(path.join(__dirname, "../../quiz-domain4.js"), "utf8");
const match = script.match(/const QUESTIONS=(\[[\s\S]*?\]);\s*const PASS_SCORE=/);
if (!match) throw new Error("Could not load Domain 4 quiz data");
const questions = JSON.parse(match[1]);
async function answerQuiz(page, lang, wrongCount = 0) {
  await page.addInitScript(() => { localStorage.setItem("htph-ccna-domain3-passed", "true"); localStorage.setItem("htph-ccna-domain3-lab-passed", "true"); });
  await page.goto(lang === "en" ? "/quiz-ccna-domain-4-en.html" : "/quiz-ccna-domaine-4-fr.html");
  for (let i = 0; i < questions.length; i++) {
    const item = questions[i][lang];
    const index = i < wrongCount ? (item.correct + 1) % 4 : item.correct;
    await page.locator('input[name="q' + i + '"][value="' + index + '"]').check();
  }
  await page.locator("#submit").click();
}
test("Domain 4 remains locked until Domain 3 is passed", async ({ page }) => {
  await page.goto("/ccna-domaine-4-fr.html");
  await expect(page.locator("#locked")).toBeVisible();
  await expect(page.locator("#unlocked")).toBeHidden();
});
test("Domain 4 unlocks after Domain 3 pass", async ({ page }) => {
  await page.addInitScript(() => { localStorage.setItem("htph-ccna-domain3-passed", "true"); localStorage.setItem("htph-ccna-domain3-lab-passed", "true"); });
  await page.goto("/ccna-domaine-4-fr.html");
  await expect(page.locator("#unlocked")).toBeVisible();
  await expect(page.locator("#locked")).toBeHidden();
});
test("Direct Domain 4 course and quiz access redirects without Domain 3 pass", async ({ page }) => {
  await page.goto("/ccna-domaine-4-cours-fr.html");
  await expect(page).toHaveURL(/ccna-domaine-4-fr\.html$/);
  await page.goto("/quiz-ccna-domaine-4-fr.html");
  await expect(page).toHaveURL(/ccna-domaine-4-fr\.html$/);
});
test("French Domain 4 quiz has 25 questions and 21/25 fails", async ({ page }) => {
  await answerQuiz(page, "fr", 4);
  await expect(page.locator("#score")).toContainText("21/25");
  await expect(page.locator("#next-link")).toBeHidden();
  expect(await page.evaluate(() => localStorage.getItem("htph-ccna-domain4-passed"))).toBeNull();
  await expect(page.locator("#feedback .feedback-line")).toHaveCount(25);
});
test("French Domain 4 passes at exactly 22/25", async ({ page }) => {
  await answerQuiz(page, "fr", 3);
  await expect(page.locator("#score")).toContainText("22/25");
  await expect(page.locator("#next-link")).toBeVisible();
  expect(await page.evaluate(() => localStorage.getItem("htph-ccna-domain4-passed"))).toBe("true");
});
test("English Domain 4 quiz passes at 25/25", async ({ page }) => {
  await answerQuiz(page, "en");
  await expect(page.locator("#score")).toContainText("25/25");
  await expect(page.locator("#next-link")).toBeVisible();
  await expect(page.locator("#quiz-title")).toContainText("Domain 4");
});

test("English Domain 4 quiz rejects 21/25", async ({ page }) => {
  await answerQuiz(page, "en", 4);
  await expect(page.locator("#score")).toContainText("21/25");
  await expect(page.locator("#next-link")).toBeHidden();
  expect(await page.evaluate(() => localStorage.getItem("htph-ccna-domain4-passed"))).toBeNull();
});
test("English Domain 4 quiz passes at exactly 22/25", async ({ page }) => {
  await answerQuiz(page, "en", 3);
  await expect(page.locator("#score")).toContainText("22/25");
  await expect(page.locator("#next-link")).toBeVisible();
  expect(await page.evaluate(() => localStorage.getItem("htph-ccna-domain4-passed"))).toBe("true");
});
test("English direct course and quiz access redirect without Domain 3 pass", async ({ page }) => {
  await page.goto("/ccna-domain-4-course-en.html");
  await expect(page).toHaveURL(/ccna-domaine-4-fr\.html$/);
  await page.goto("/quiz-ccna-domain-4-en.html");
  await expect(page).toHaveURL(/ccna-domaine-4-fr\.html$/);
});
