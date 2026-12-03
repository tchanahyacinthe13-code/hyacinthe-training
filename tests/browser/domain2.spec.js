const { test, expect } = require("@playwright/test");
const fs = require("node:fs");
const path = require("node:path");

const script = fs.readFileSync(path.join(__dirname, "../../quiz-domain2.js"), "utf8");
const match = script.match(/const QUESTIONS=(\[[\s\S]*?\]);\s*const PASS_SCORE=/);
if (!match) throw new Error("Could not load Domain 2 quiz data");
const questions = JSON.parse(match[1]);

async function answerQuiz(page, lang, wrongCount = 0) {
  await page.addInitScript(() => { localStorage.setItem("htph-ccna-domain1-passed", "true"); localStorage.setItem("htph-ccna-domain1-lab-passed", "true"); });
  await page.goto(lang === "en" ? "/quiz-ccna-domain-2-en.html" : "/quiz-ccna-domaine-2-fr.html");
  for (let i = 0; i < questions.length; i++) {
    const item = questions[i][lang];
    const index = i < wrongCount ? (item.correct + 1) % 4 : item.correct;
    await page.locator('input[name="q' + i + '"][value="' + index + '"]').check();
  }
  await page.locator("#submit").click();
}

test("Domain 2 remains locked until Domain 1 is passed", async ({ page }) => {
  await page.goto("/ccna-domaine-2-fr.html");
  await expect(page.locator("#domain-locked")).toBeVisible();
  await expect(page.locator("#domain-unlocked")).toBeHidden();
});

test("Direct course access redirects when Domain 1 is not passed", async ({ page }) => {
  await page.goto("/ccna-domaine-2-cours-fr.html");
  await expect(page).toHaveURL(/ccna-domaine-2-fr\.html$/);
  await expect(page.locator("#domain-locked")).toBeVisible();
});

test("Domain 1 pass unlocks Domain 2 gate and course", async ({ page }) => {
  await page.addInitScript(() => { localStorage.setItem("htph-ccna-domain1-passed", "true"); localStorage.setItem("htph-ccna-domain1-lab-passed", "true"); });
  await page.goto("/ccna-domaine-2-fr.html");
  await expect(page.locator("#domain-unlocked")).toBeVisible();
  await expect(page.locator("#domain-locked")).toBeHidden();
  await page.getByRole("link", { name: "Cours en français" }).click();
  await expect(page).toHaveURL(/ccna-domaine-2-cours-fr\.html$/);
  await expect(page.getByRole("heading", { name: /Commutation et accès réseau/i })).toBeVisible();
});

test("French quiz has 25 questions and 21/25 does not pass", async ({ page }) => {
  await answerQuiz(page, "fr", 4);
  await expect(page.locator("#score")).toContainText("21/25");
  await expect(page.locator("#next-link")).toBeHidden();
  expect(await page.evaluate(() => localStorage.getItem("htph-ccna-domain2-passed"))).toBeNull();
  await expect(page.locator("#feedback .feedback-line")).toHaveCount(25);
});

test("French quiz unlocks next domain at exactly 22/25", async ({ page }) => {
  await answerQuiz(page, "fr", 3);
  await expect(page.locator("#score")).toContainText("22/25");
  await expect(page.locator("#next-link")).toBeVisible();
  expect(await page.evaluate(() => localStorage.getItem("htph-ccna-domain2-passed"))).toBe("true");
});

test("English quiz renders and passes at 25/25", async ({ page }) => {
  await answerQuiz(page, "en", 0);
  await expect(page.locator("#score")).toContainText("25/25");
  await expect(page.locator("#next-link")).toBeVisible();
  await expect(page.locator("#quiz-title")).toContainText("Domain 2");
});

test("Quiz resets answers and hides previous result", async ({ page }) => {
  await answerQuiz(page, "fr", 0);
  await page.locator("#reset").click();
  await expect(page.locator("#result")).toBeHidden();
  await expect(page.locator('input[name="q0"]:checked')).toHaveCount(0);
});
