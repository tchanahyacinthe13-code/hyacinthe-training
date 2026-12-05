const { test, expect } = require("@playwright/test");

test("Security+ lesson displays five questions and grades a correct attempt", async ({ page }) => {
  await page.goto("/cybersecurity-security-plus.html");
  await expect(page.getByRole("heading", { name: /Les objectifs fondamentaux de la sécurité/ })).toBeVisible();
  const form = page.locator("#security-quiz");
  await expect(form.locator("fieldset")).toHaveCount(5);

  const answers = { q1: "b", q2: "a", q3: "b", q4: "a", q5: "b" };
  for (const [name, value] of Object.entries(answers)) {
    await form.locator(`input[name="${name}"][value="${value}"]`).check();
  }

  await form.getByRole("button", { name: "Soumettre mes réponses" }).click();
  await expect(page.locator("#security-result")).toContainText("5/5 (100 %)");
  await expect(page.locator("#security-result")).toContainText("Excellent travail.");

  await form.getByRole("button", { name: "Recommencer" }).click();
  await expect(page.locator("#security-result")).toBeHidden();
  await expect(form.locator('input[type="radio"]:checked')).toHaveCount(0);
});
