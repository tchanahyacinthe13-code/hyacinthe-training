const { test, expect } = require("@playwright/test");

test("CompTIA A+ module 2 is reachable from the learning page", async ({ page }) => {
  await page.goto("/apprendre.html");
  await page.getByText("Module 2 · Réseaux et périphériques", { exact: true }).click();
  await page.getByRole("link", { name: /Ouvrir le module 2/ }).click();
  await expect(page).toHaveURL(/comptia-a-plus-module-2\.html$/);
  await expect(page.getByRole("heading", { name: /Réseaux et périphériques/ })).toBeVisible();
});

test("CompTIA A+ module 2 quiz validates a complete passing attempt", async ({ page }) => {
  await page.goto("/comptia-a-plus-module-2.html");
  const answers = { q1: "a", q2: "a", q3: "b", q4: "c", q5: "a", q6: "b" };
  for (const [name, value] of Object.entries(answers)) {
    await page.locator('input[name="' + name + '"][value="' + value + '"]').check();
  }
  await page.getByRole("button", { name: "Corriger mes réponses" }).click();
  await expect(page.locator("#quiz-result")).toContainText("6/6");
  await expect(page.locator("#quiz-result")).toContainText("100 %");
});

test("CompTIA A+ module 2 quiz reset clears the previous result and answers", async ({ page }) => {
  await page.goto("/comptia-a-plus-module-2.html");
  await page.locator('input[name="q1"][value="a"]').check();
  await page.locator('input[name="q2"][value="a"]').check();
  await page.locator('input[name="q3"][value="b"]').check();
  await page.locator('input[name="q4"][value="c"]').check();
  await page.locator('input[name="q5"][value="a"]').check();
  await page.locator('input[name="q6"][value="b"]').check();
  await page.getByRole("button", { name: "Corriger mes réponses" }).click();
  await expect(page.locator("#quiz-result")).toBeVisible();
  await page.getByRole("button", { name: "Réinitialiser" }).click();
  await expect(page.locator("#quiz-result")).toBeHidden();
  await expect(page.locator('input:checked')).toHaveCount(0);
});

test("CompTIA A+ program links module 1 and module 2 courses", async ({ page }) => {
  await page.goto("/comptia-a-plus-programme.html");
  await expect(page.getByRole("link", { name: "Ouvrir le cours du module 1" })).toHaveAttribute("href", "comptia-a-plus-module-1.html");
  await expect(page.getByRole("link", { name: "Ouvrir le cours du module 2" })).toHaveAttribute("href", "comptia-a-plus-module-2.html");
});


for (const moduleNumber of [3, 4, 5, 6]) {
  test(`CompTIA A+ module ${moduleNumber} loads its lesson and formative quiz`, async ({ page }) => {
    await page.goto(`/comptia-a-plus-module-${moduleNumber}.html`);
    await expect(page.getByRole("heading", { name: /Vérifier les acquis/ })).toBeVisible();
    await expect(page.locator("#quiz fieldset")).toHaveCount(3);
    await expect(page.getByRole("button", { name: "Corriger" })).toBeVisible();
  });
}

test("CompTIA A+ programme lists all six modules and both current exam codes", async ({ page }) => {
  await page.goto("/comptia-a-plus-programme.html");
  await expect(page.getByRole("heading", { name: /Core 1.*220-1201/ })).toBeVisible();
  await expect(page.getByRole("heading", { name: /Core 2.*220-1202/ })).toBeVisible();
  for (const moduleNumber of [1, 2, 3, 4, 5, 6]) {
    await expect(page.locator(`a[href="comptia-a-plus-module-${moduleNumber}.html"]`)).toBeVisible();
  }
});
