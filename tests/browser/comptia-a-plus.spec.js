const { test, expect } = require("@playwright/test");

for (const moduleNumber of [1, 2, 3, 4, 5, 6]) {
  test(`CompTIA A+ module ${moduleNumber} has a 20-question assessment`, async ({ page }) => {
    await page.goto(`/comptia-a-plus-module-${moduleNumber}.html`);
    await expect(page.getByRole("heading", { name: /QCM de validation — 20 questions/ })).toBeVisible();
    await expect(page.locator("#quiz-questions fieldset")).toHaveCount(20);
    await expect(page.getByText(/17\/20 \(85 %\)/)).toBeVisible();
  });

  test(`CompTIA A+ module ${moduleNumber} requires 17 correct answers to pass`, async ({ page }) => {
    await page.goto(`/comptia-a-plus-module-${moduleNumber}.html`);
    const fields = page.locator("#quiz-questions fieldset");
    for (let i = 0; i < 20; i++) {
      const field = fields.nth(i);
      const correct = await field.getAttribute("data-correct");
      const inputs = field.locator("input");
      const values = await inputs.evaluateAll((els) => els.map((el) => el.value));
      const selected = i < 17 ? correct : values.find((value) => value !== correct);
      await field.locator("input").evaluateAll((els, value) => {
        const target = els.find((el) => el.value === value);
        if (target) target.checked = true;
      }, selected);
    }
    await page.getByRole("button", { name: "Corriger mes réponses" }).click();
    await expect(page.locator("#quiz-result")).toContainText("17/20");
    await expect(page.locator("#quiz-result")).toContainText("Étape validée");
    await expect(page.locator("#next-step a")).toBeVisible();
  });

  test(`CompTIA A+ module ${moduleNumber} does not pass with 16 correct answers`, async ({ page }) => {
    await page.goto(`/comptia-a-plus-module-${moduleNumber}.html`);
    const fields = page.locator("#quiz-questions fieldset");
    for (let i = 0; i < 20; i++) {
      const field = fields.nth(i);
      const correct = await field.getAttribute("data-correct");
      const values = await field.locator("input").evaluateAll((els) => els.map((el) => el.value));
      const selected = i < 16 ? correct : values.find((value) => value !== correct);
      await field.locator("input").evaluateAll((els, value) => {
        const target = els.find((el) => el.value === value);
        if (target) target.checked = true;
      }, selected);
    }
    await page.getByRole("button", { name: "Corriger mes réponses" }).click();
    await expect(page.locator("#quiz-result")).toContainText("16/20");
    await expect(page.locator("#quiz-result")).toContainText("Étape non validée");
    await expect(page.locator("#next-step")).toBeHidden();
  });
}

test("CompTIA A+ programme lists both current exam codes and all six modules", async ({ page }) => {
  await page.goto("/comptia-a-plus-programme.html");
  await expect(page.getByRole("heading", { name: /Core 1.*220-1201/ })).toBeVisible();
  await expect(page.getByRole("heading", { name: /Core 2.*220-1202/ })).toBeVisible();
  await expect(page.getByText(/17\/20 \(85 %\)/)).toBeVisible();
  for (const moduleNumber of [1, 2, 3, 4, 5, 6]) {
    await expect(page.locator(`a[href="comptia-a-plus-module-${moduleNumber}.html"]`)).toBeVisible();
  }
});
