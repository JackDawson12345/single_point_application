class Component < ApplicationRecord
  validates :name, presence: true, uniqueness: true
  validates :component_type, presence: true

  # Virtual attributes for form handling
  def html_content
    content&.dig('html_content') || ''
  end

  def html_content=(value)
    self.content = (content || {}).merge('html_content' => value)
  end

  def css_content
    content&.dig('css_content') || ''
  end

  def css_content=(value)
    self.content = (content || {}).merge('css_content' => value)
  end

  def js_content
    content&.dig('js_content') || ''
  end

  def js_content=(value)
    self.content = (content || {}).merge('js_content' => value)
  end

  # JSON field accessors with validation
  def editable_fields=(value)
    if value.is_a?(String)
      begin
        super(value.present? ? JSON.parse(value) : {})
      rescue JSON::ParserError
        super({})
        errors.add(:editable_fields, "must be valid JSON")
      end
    else
      super(value)
    end
  end

  def field_types=(value)
    if value.is_a?(String)
      begin
        super(value.present? ? JSON.parse(value) : {})
      rescue JSON::ParserError
        super({})
        errors.add(:field_types, "must be valid JSON")
      end
    else
      super(value)
    end
  end

  def template_patterns=(value)
    if value.is_a?(String)
      begin
        super(value.present? ? JSON.parse(value) : {})
      rescue JSON::ParserError
        super({})
        errors.add(:template_patterns, "must be valid JSON")
      end
    else
      super(value)
    end
  end

  # Helper methods for display
  def editable_fields_display
    editable_fields.is_a?(Hash) ? JSON.pretty_generate(editable_fields) : editable_fields.to_s
  end

  def field_types_display
    field_types.is_a?(Hash) ? JSON.pretty_generate(field_types) : field_types.to_s
  end

  def template_patterns_display
    template_patterns.is_a?(Hash) ? JSON.pretty_generate(template_patterns) : template_patterns.to_s
  end

  def rendered_html_content(theme = nil, current_user = nil)
    return html_content unless html_content.present?

    content = html_content.dup

    # Handle editable_fields if present
    if editable_fields.present?
      begin
        fields_hash = editable_fields
        fields_hash.each do |key, value|
          content.gsub!("{{#{key}}}", value.to_s)
        end
      rescue JSON::ParserError => e
        Rails.logger.error "Failed to parse editable_fields: #{e.message}"
      end
    end

    # Handle special nav_items replacement
    if content.include?('{{nav_items}}') && theme.present?
      nav_items_html = generate_nav_items(theme, current_user)
      content.gsub!('{{nav_items}}', nav_items_html)
    end

    content
  end

  def rendered_manage_html_content(theme = nil, current_user = nil, theme_page = nil, component = nil)
    return html_content unless html_content.present?

    content = html_content.dup

    # Handle editable_fields if present
    if editable_fields.present?
      begin
        fields_hash = editable_fields
        fields_hash.each do |key, value|
          websiteCustomisation = current_user.website.customisations

          if websiteCustomisation.blank?
            content.gsub!("{{#{key}}}", value.to_s)
          else
            content.gsub!("{{#{key}}}", websiteCustomisation.first.field_value)
          end

        end
      rescue JSON::ParserError => e
        Rails.logger.error "Failed to parse editable_fields: #{e.message}"
      end
    end

    # Handle special nav_items replacement
    if content.include?('{{nav_items}}') && theme.present?
      nav_items_html = generate_nav_items(theme, current_user)
      content.gsub!('{{nav_items}}', nav_items_html)
    elsif content.include?('{{services}}') && theme.present?
      services_html = generate_service_items(theme, current_user)
      content.gsub!('{{services}}', services_html)
    end

    content
  end

  private
  # Admin Theme Page Preview Navbar
  def generate_nav_items(theme, current_user = nil)

    return '' unless theme.pages&.any?

    nav_template = get_nav_item_template

    theme.pages.sort_by { |name, data| data['position'].to_i }.map do |theme_page|

      item_html = nav_template.dup

      # Replace nav_item with page_type
      item_html.gsub!('{{nav_item}}', theme_page[0])

      # Replace nav_item_link based on user role
      if current_user&.role == 0
        link = Rails.application.routes.url_helpers.admin_theme_pages_preview_path(
          id: theme.id,
          theme_page_id: theme_page[1]['theme_page_id']
        )
      else
        link = '/manage/website/preview/' + theme_page[1]['slug']
      end

      item_html.gsub!('{{nav_item_link}}', link)
      item_html
    end.join("\n")
  end
  # Admin Theme Page Preview Navbar
  def get_nav_item_template
    return '' unless template_patterns.present?

    begin

      patterns_hash = template_patterns
      patterns_hash['nav_items'] || ''
    rescue JSON::ParserError => e
      Rails.logger.error "Failed to parse template_patterns: #{e.message}"
      ''
    end
  end


end