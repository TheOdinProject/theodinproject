require 'rails_helper'

RSpec.describe 'Admin learners' do
  before do
    sign_in(create(:admin_user))

    create(:user, username: 'John', email: 'john@email.com')
    create(:user, username: 'Jane', email: 'jane@email.com')
  end

  it 'can search for learners' do
    visit admin_learners_path

    fill_in 'search_term', with: 'John'

    within(:test_id, 'learners-list') do
      expect(page).to have_text('John')
      expect(page).to have_no_text('Jane')
    end
  end

  it 'can delete a learner' do
    visit admin_learners_path

    within(:test_id, 'learners-list') do
      click_on 'John'
    end

    find(:test_id, 'delete-button').click
    find(:test_id, 'confirm-delete-button').click
    expect(page).to have_text('Learner deleted')

    within(:test_id, 'learners-list') do
      expect(page).to have_no_text('John')
    end
  end
end
