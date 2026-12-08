require 'rails_helper'

RSpec.describe Theme::SwitcherComponent, type: :component do
  context 'when dark mode is enabled' do
    it 'renders a button that switches to the light theme' do
      component = described_class.new(current_theme: Users::Theme.for('dark'))

      render_inline(component)

      expect(page).to have_css("form[action='/themes?theme=light'] button[type='submit']")
      expect(page).not_to have_link(href: '/themes?theme=light')
    end
  end

  context 'when dark mode is not enabled' do
    it 'renders a button that switches to the dark theme' do
      component = described_class.new(current_theme: Users::Theme.for('light'))

      render_inline(component)

      expect(page).to have_css("form[action='/themes?theme=dark'] button[type='submit']")
      expect(page).not_to have_link(href: '/themes?theme=dark')
    end
  end

  it 'does not label the switcher from the icon' do
    component = described_class.new(current_theme: Users::Theme.for('dark'))

    render_inline(component)

    expect(page).not_to have_css('svg title')
  end
end
