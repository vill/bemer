# frozen_string_literal: true

RSpec.describe Bemer::EntityBuilder do
  describe '#tag' do
    it 'replaces underscores in the default block tag when it is a symbol' do
      Bemer.config.default_block_tag = :turbo_frame

      expect(described_class.new(:block).tag).to eq :'turbo-frame'
    end

    it 'replaces underscores in the default element tag when it is a symbol' do
      Bemer.config.default_element_tag = :turbo_frame

      expect(described_class.new(:block, :elem).tag).to eq :'turbo-frame'
    end

    it 'preserves underscores in a string default tag' do
      Bemer.config.default_block_tag = 'turbo_frame'

      expect(described_class.new(:block).tag).to eq 'turbo_frame'
    end
  end

  describe '#tag=' do
    it 'replaces underscores when assigning a symbol tag' do
      entity_builder = described_class.new(:block)
      entity_builder.tag = :turbo_frame

      expect(entity_builder.tag).to eq :'turbo-frame'
    end
  end

  context 'when block name is missing' do
    let(:entity_builder) { described_class.new(nil, :elem) }

    describe '#attrs' do
      subject { entity_builder.attrs }

      it { is_expected.to be_empty }
    end
  end

  context 'when block name and elem name are missing' do
    let(:entity_builder) { described_class.new }

    describe '#attrs' do
      subject { entity_builder.attrs }

      it { is_expected.to be_empty }
    end
  end

  context 'when an entity is a block' do
    let(:entity_builder) { described_class.new(:block) }

    describe '#attrs' do
      subject(:attrs) { entity_builder.attrs }

      it { expect(attrs).to include(class: 'block') }
    end
  end

  context 'when an entity is an element' do
    let(:entity_builder) { described_class.new(:block, :elem) }

    describe '#attrs' do
      subject(:attrs) { entity_builder.attrs }

      it { expect(attrs).to include(class: 'block__elem') }
    end
  end
end
