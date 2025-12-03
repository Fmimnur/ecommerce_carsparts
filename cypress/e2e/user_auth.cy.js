describe('User Signup and Login', () => {
  const testEmail = `test${Date.now()}@example.com`
  const testPassword = 'password123'

  it('can view signup page', () => {
    cy.visit('/users/sign_up')
    cy.contains('Sign Up')
  })

  it('shows error for invalid signup', () => {
    cy.visit('/users/sign_up')
    cy.get('input[name="user[first_name]"]').type('Test')
    cy.get('input[name="user[last_name]"]').type('User')
    cy.get('input[name="user[email]"]').type('invalid-email')
    cy.get('input[name="user[password]"]').type('123')
    cy.get('input[name="user[password_confirmation]"]').type('123')
    cy.get('input[type="submit"]').click()
    cy.contains('error')
  })

  it('can signup successfully', () => {
    cy.visit('/users/sign_up')
    cy.get('input[name="user[first_name]"]').type('Test')
    cy.get('input[name="user[last_name]"]').type('User')
    cy.get('input[name="user[email]"]').type(testEmail)
    cy.get('input[name="user[password]"]').type(testPassword)
    cy.get('input[name="user[password_confirmation]"]').type(testPassword)
    cy.get('input[type="submit"]').click()
    cy.contains('Logout')
  })

  it('can view login page', () => {
    cy.visit('/users/sign_in')
    cy.contains('Login')
  })

  it('shows error for invalid login', () => {
    cy.visit('/users/sign_in')
    cy.get('input[name="user[email]"]').type('wrong@example.com')
    cy.get('input[name="user[password]"]').type('wrongpassword')
    cy.get('input[type="submit"]').click()
    cy.contains('Invalid')
  })

  it('can login and logout', () => {
    // First signup
    cy.visit('/users/sign_up')
    const email = `test${Date.now()}@example.com`
    cy.get('input[name="user[first_name]"]').type('Test')
    cy.get('input[name="user[last_name]"]').type('User')
    cy.get('input[name="user[email]"]').type(email)
    cy.get('input[name="user[password]"]').type(testPassword)
    cy.get('input[name="user[password_confirmation]"]').type(testPassword)
    cy.get('input[type="submit"]').click()
    cy.contains('Logout').click()

    // Then login
    cy.visit('/users/sign_in')
    cy.get('input[name="user[email]"]').type(email)
    cy.get('input[name="user[password]"]').type(testPassword)
    cy.get('input[type="submit"]').click()
    cy.contains('Logout')
  })
})