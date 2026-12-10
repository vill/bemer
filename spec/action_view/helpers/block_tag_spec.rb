# frozen_string_literal: true

RSpec.describe 'block_tag helper' do
  delegate :block_tag, to: :view

  it 'replaces underscores with hyphens in symbol tag names' do
    attributes = { id: 'articles', class: 'articles', 'data-turbo-action': 'advance' }
    html       = block_tag :articles, tag: :turbo_frame, id: 'articles', data: { turbo_action: 'advance' }

    expect(html).to have_empty_tag('turbo-frame', with: attributes, count: 1)
  end

  it 'preserves underscores in string tag names' do
    html = block_tag :articles, tag: 'turbo_frame'

    expect(html).to have_empty_tag('turbo_frame', with: { class: 'articles' }, count: 1)
  end
end
