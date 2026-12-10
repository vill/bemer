# Хелперы для DOM

Каждый хелпер принимает имя блока и необязательное имя элемента: `(block, element = nil)`.

Подчёркивания в символах заменяются дефисами, а в строках сохраняются.
Между блоком и элементом используется `Bemer.config.element_name_separator`.
Если элемент не передан или равен `nil`, используется только имя блока.
Если имя блока пустое или явно передан пустой элемент, все четыре хелпера возвращают `''`.
Хелперы селекторов добавляют только `.` или `#`: используйте имена, которые не требуют экранирования в CSS.

## bem_dom_class

Возвращает имя одного BEM-класса для HTML-атрибута `class`.

```ruby
bem_dom_class(:modal, :body) # => "modal__body"
```

## bem_dom_id

Возвращает значение HTML-атрибута `id` без `#`.

```ruby
bem_dom_id(:modal, :body) # => "modal__body"
```

Одинаковые аргументы дают одинаковый ID. Если на странице несколько экземпляров компонента,
включите в имя блока ключ экземпляра, чтобы ID оставался уникальным.

## bem_dom_class_selector

Возвращает CSS-селектор по классу.

```ruby
bem_dom_class_selector(:modal, :body) # => ".modal__body"
```

## bem_dom_id_selector

Возвращает CSS-селектор по ID.

```ruby
bem_dom_id_selector(:modal, :body) # => "#modal__body"
```

Например, селектор по ID можно использовать в `data-bs-target` для открытия модалки Bootstrap:

```slim
button type="button" data-bs-toggle="modal" data-bs-target=bem_dom_id_selector(:transfer_modal)
  | Transfer Stock

.modal id=bem_dom_id(:transfer_modal)
  .modal-dialog
    .modal-content
      .modal-body id=bem_dom_id(:transfer_modal, :body)
```

