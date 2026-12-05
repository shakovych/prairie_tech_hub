describe(
  "Checkout Flow",
  () => {

    beforeEach(() => {
      cy.login(
        "admin@prairietechhub.ca",
        "Admin123!"
      );
    });

    it(
      "adds product to cart",
      () => {
        cy.visit("/products");

        cy.contains(/view product/i)
          .first()
          .click();

        cy.contains(/add to cart/i)
          .first()
          .click();

        cy.visit("/cart");

        cy.contains(/shopping cart/i);
      }
    );

    it(
      "updates quantity",
      () => {
        cy.visit("/products");

        cy.contains(/view product/i)
          .first()
          .click();

        cy.contains(/add to cart/i)
          .first()
          .click();

        cy.visit("/cart");

        cy.get("input[type='number']")
          .first()
          .clear()
          .type("3");

        cy.contains(/update/i)
          .first()
          .click();

        cy.contains(/subtotal/i);
      }
    );

    it(
      "removes an item",
      () => {
        cy.visit("/products");

        cy.contains(/view product/i)
          .first()
          .click();

        cy.contains(/add to cart/i)
          .first()
          .click();

        cy.visit("/cart");

        cy.contains(/remove/i)
          .first()
          .click();

        cy.contains(/empty/i);
      }
    );
  }
);