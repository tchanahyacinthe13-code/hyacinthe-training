const { test, expect } = require("@playwright/test");
const fs = require("node:fs");
const path = require("node:path");
const script = fs.readFileSync(path.join(__dirname, "../../quiz-domain3.js"), "utf8");
const match = script.match(/const QUESTIONS=(\[[\s\S]*?\]);\s*const PASS_SCORE=/);
if (!match) throw new Error("Could not load Domain 3 quiz data");
const questions = JSON.parse(match[1]);
async function answerQuiz(page, lang, wrongCount = 0) {
  await page.addInitScript(() => { localStorage.setItem("htph-ccna-domain2-passed", "true"); localStorage.setItem("htph-ccna-domain2-lab-passed", "true"); });
  await page.goto(lang === "en" ? "/quiz-ccna-domain-3-en.html" : "/quiz-ccna-domaine-3-fr.html");
  for (let i = 0; i < questions.length; i++) {
    const item = questions[i][lang];
    const index = i < wrongCount ? (item.correct + 1) % 4 : item.correct;
    await page.locator('input[name="q' + i + '"][value="' + index + '"]').check();
  }
  await page.locator("#submit").click();
}
test("Domain 3 stays locked until Domain 2 is passed", async ({ page }) => {
  await page.goto("/ccna-domaine-3-fr.html");
  await expect(page.locator("#locked")).toBeVisible();
  await expect(page.locator("#unlocked")).toBeHidden();
});
test("Domain 3 unlocks after Domain 2 pass", async ({ page }) => {
  await page.addInitScript(() => { localStorage.setItem("htph-ccna-domain2-passed", "true"); localStorage.setItem("htph-ccna-domain2-lab-passed", "true"); });
  await page.goto("/ccna-domaine-3-fr.html");
  await expect(page.locator("#unlocked")).toBeVisible();
  await expect(page.locator("#locked")).toBeHidden();
});
test("Direct Domain 3 course access redirects without Domain 2 pass", async ({ page }) => {
  await page.goto("/ccna-domaine-3-cours-fr.html");
  await expect(page).toHaveURL(/ccna-domaine-3-fr\.html$/);
});
test("Direct Domain 3 quiz access redirects without Domain 2 pass", async ({ page }) => {
  await page.goto("/quiz-ccna-domaine-3-fr.html");
  await expect(page).toHaveURL(/ccna-domaine-3-fr\.html$/);
});
test("French Domain 3 quiz has 25 questions and 21/25 fails", async ({ page }) => {
  await answerQuiz(page, "fr", 4);
  await expect(page.locator("#score")).toContainText("21/25");
  await expect(page.locator("#next-link")).toBeHidden();
  expect(await page.evaluate(() => localStorage.getItem("htph-ccna-domain3-passed"))).toBeNull();
  await expect(page.locator("#feedback .feedback-line")).toHaveCount(25);
});
test("French Domain 3 quiz passes at exactly 22/25", async ({ page }) => {
  await answerQuiz(page, "fr", 3);
  await expect(page.locator("#score")).toContainText("22/25");
  await expect(page.locator("#next-link")).toBeVisible();
  expect(await page.evaluate(() => localStorage.getItem("htph-ccna-domain3-passed"))).toBe("true");
});
test("English Domain 3 quiz renders and passes at 25/25", async ({ page }) => {
  await answerQuiz(page, "en");
  await expect(page.locator("#score")).toContainText("25/25");
  await expect(page.locator("#next-link")).toBeVisible();
  await expect(page.locator("#quiz-title")).toContainText("Domain 3");
});
