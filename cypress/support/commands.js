Cypress.Commands.add(
  "login",
  (email, password) => {
    cy.visit("/login");

    cy.get("#user_email")
      .clear()
      .type(email);

    cy.get("#user_password")
      .clear()
      .type(password);

    cy.get(
      "form#new_user input[type='submit'], form#new_user button[type='submit'], form[action*='sign_in'] input[type='submit'], form[action*='sign_in'] button[type='submit']"
    )
      .first()
      .click();
  }
);