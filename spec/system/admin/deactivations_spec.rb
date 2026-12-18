require 'rails_helper'

RSpec.describe 'Admin team member deactivation' do
  it 'deactivates a team member' do
    admin = create(:admin_user, :activated)
    other_admin = create(:admin_user, :activated, email: 'otheradmin@odin.com', password: 'password')

    sign_in(admin)

    visit admin_team_path

    within("#admin_user_#{other_admin.id}") do
      find(:test_id, 'dropdown-button').click
      find(:test_id, 'deactivate-btn').click
    end

    find(:test_id, 'confirm-deactivate-btn').click

    within('#deactivated_team_members') do
      expect(page).to have_text(other_admin.name)
    end

    using_session('other_admin') do
      visit new_admin_user_session_path

      fill_in 'Email', with: other_admin.email
      fill_in 'Password', with: other_admin.password
      within 'form' do
        click_on 'Sign in'
      end

      expect(page).to have_current_path(new_admin_user_session_path)
      expect(page).to have_text('Your account is deactivated')
    end
  end
end
