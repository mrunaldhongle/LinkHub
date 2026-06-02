# Pagy navigation helper using Tailwind CSS
module PagyHelper
  include Pagy::Frontend

  def pagy_nav(pagy)
    return "" unless pagy.pages > 1

    html = '<nav class="flex items-center gap-1">'

    # Previous
    if pagy.prev
      html += link_to("←", url_for(page: pagy.prev),
        class: "px-3 py-2 rounded-lg text-sm font-medium text-gray-600 hover:bg-gray-100 dark:text-gray-400 dark:hover:bg-gray-800 transition-colors")
    end

    # Pages
    pagy.series.each do |item|
      case item
      when Integer
        html += link_to(item, url_for(page: item),
          class: "px-3 py-2 rounded-lg text-sm font-medium text-gray-600 hover:bg-gray-100 dark:text-gray-400 dark:hover:bg-gray-800 transition-colors")
      when String
        html += "<span class='px-3 py-2 rounded-lg text-sm font-bold bg-brand-500 text-white'>#{item}</span>"
      when :gap
        html += "<span class='px-2 text-gray-400'>…</span>"
      end
    end

    # Next
    if pagy.next
      html += link_to("→", url_for(page: pagy.next),
        class: "px-3 py-2 rounded-lg text-sm font-medium text-gray-600 hover:bg-gray-100 dark:text-gray-400 dark:hover:bg-gray-800 transition-colors")
    end

    html += "</nav>"
    html.html_safe
  end
end
