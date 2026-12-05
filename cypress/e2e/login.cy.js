describe("Login", () => {

  it(
    "logs in successfully",
    () => {

      cy.login(
        "admin@prairietechhub.ca",
        "Admin123!"
      );

      cy.contains(
        "Orders"
      );

    }
  );

  it(
    "fails with invalid password",
    () => {

      cy.visit("/login");

      cy.get("#user_email")
        .type(
          "admin@prairietechhub.ca"
        );

      cy.get("#user_password")
        .type(
          "WrongPassword"
        );

      cy.get(
        "form#new_user input[type='submit'], form#new_user button[type='submit'], form[action*='sign_in'] input[type='submit'], form[action*='sign_in'] button[type='submit']"
      )
        .first()
        .click();

      cy.contains(
        "Invalid"
      );

    }
  );

});