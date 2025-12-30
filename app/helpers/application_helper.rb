module ApplicationHelper

  # Возвращает полный заголовок на основе заголовка страницы.
  def full_title(page_title = '')
    base_title = "Ruby on Rails Tutorial Sample App"
    if page_title.empty?
      base_title
    else
      page_title + " | " + base_title
    end
  end


  def conditional_image_tag(image_path, alt_text, content_to_check, url = nil)
    should_have_border = content_to_check.to_s.length > 15
    image_classes = should_have_border ? "border border-3 border-danger" : ""
    image = image_tag(image_path, alt: alt_text, class: image_classes)
    if url.present?
      link_to(image, url)
    else
      image
    end
  end
end
