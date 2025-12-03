describe('Shopping Cart and Checkout', () => {
  beforeEach(() => {
    cy.visit('/')
  })

  it('can view products page', () => {
    cy.visit('/products')
    cy.contains('Our Products')
  })

  it('can view a product detail', () => {
    cy.visit('/products')
    cy.get('.card').first().find('a').contains('View Details').click()
    cy.contains('Add to Cart')
  })

  it('can add product to cart', () => {
    cy.visit('/products')
    cy.get('.card').first().find('a').contains('View Details').click()
    cy.contains('Add to Cart').click()
    cy.contains('added to cart')
  })

  it('can view cart', () => {
    cy.visit('/cart')
    cy.contains('Shopping Cart')
  })

  it('can update cart quantity', () => {
    cy.visit('/products')
    cy.get('.card').first().find('a').contains('View Details').click()
    cy.contains('Add to Cart').click()
    cy.visit('/cart')
    cy.get('input[type="number"]').clear().type('2')
    cy.contains('Update').click()
    cy.contains('Cart updated')
  })

  it('can remove item from cart', () => {
    cy.visit('/products')
    cy.get('.card').first().find('a').contains('View Details').click()
    cy.contains('Add to Cart').click()
    cy.visit('/cart')
    cy.contains('Remove').click()
    cy.contains('Item removed')
  })

  it('redirects to login for checkout', () => {
    cy.visit('/products')
    cy.get('.card').first().find('a').contains('View Details').click()
    cy.contains('Add to Cart').click()
    cy.visit('/cart')
    cy.contains('Proceed to Checkout').click()
    cy.url().should('include', '/users/sign_in')
  })
})