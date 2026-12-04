require "test_helper"

class AuthenticationRedirectsTest < ActionDispatch::IntegrationTest
  self.fixture_table_names = []

  test "root opens the login page" do
    get root_path

    assert_redirected_to new_user_session_path
    follow_redirect!
    assert_select "h1", "Entrar"
    assert_select ".auth-eyebrow", "Star Filmes"
    assert_select "title", "Entrar | Star Filmes"
  end

  test "successful login redirects to the user page" do
    user = User.create!(email: "login@example.com", password: "password123")

    post user_session_path, params: {
      user: { email: user.email, password: "password123" }
    }

    assert_redirected_to user_path
    follow_redirect!
    assert_select "h2", "Marvel"
    assert_select ".brand-mark", text: /STAR\s+FILMES/
    assert_select ".account-area__email", user.email
  end

  test "successful registration redirects to the user page" do
    post user_registration_path, params: {
      user: {
        email: "new-user@example.com",
        password: "password123",
        password_confirmation: "password123"
      }
    }

    assert_redirected_to user_path
  end

  test "star wars route renders its own theme and Portuguese titles" do
    get user_franchise_path(franchise: "star-wars")

    assert_response :success
    assert_select "main.theme-star-wars"
    assert_select "li.timeline-item--series h3", text: "O Acólito"
    assert_select "li.timeline-item--film h3", text: "Episódio I: A Ameaça Fantasma"
  end

  test "Marvel timeline colors match each content type" do
    get user_franchise_path(franchise: "marvel")

    assert_response :success
    assert_select "li.timeline-item--series h3", text: "Agente Carter"
    assert_select "li.timeline-item--special h3", text: "Lobisomem na Noite"
    assert_select "li.timeline-item--film h3", text: "Capitão América: O Primeiro Vingador"
  end
end
