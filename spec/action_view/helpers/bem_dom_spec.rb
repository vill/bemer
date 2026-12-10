# frozen_string_literal: true

RSpec.describe 'BEM DOM helpers' do
  {
    bem_dom_class:          '',
    bem_dom_id:             '',
    bem_dom_class_selector: '.',
    bem_dom_id_selector:    '#'
  }.each do |helper, prefix|
    describe helper.to_s do
      it 'builds a name for a block without an element' do
        expect(view.public_send(helper, :transfer_modal)).to eq("#{prefix}transfer-modal")
      end

      it 'builds a name for a block and element' do
        expect(view.public_send(helper, :transfer_modal, :modal_body)).to eq("#{prefix}transfer-modal__modal-body")
      end

      it 'preserves underscores in string names' do
        expect(view.public_send(helper, 'transfer_modal', 'modal_body')).to eq("#{prefix}transfer_modal__modal_body")
      end

      it 'returns an empty string when the block is nil' do
        expect(view.public_send(helper, nil, :body)).to eq('')
      end

      it 'returns an empty string when the element is an empty string' do
        expect(view.public_send(helper, :modal, '')).to eq('')
      end

      it 'returns an empty string when the element is false' do
        expect(view.public_send(helper, :modal, false)).to eq('')
      end

      context 'with a custom element separator' do
        before { Bemer.config.element_name_separator = '___' }

        it 'uses the configured separator' do
          expect(view.public_send(helper, :modal, :body)).to eq("#{prefix}modal___body")
        end
      end
    end
  end
end
