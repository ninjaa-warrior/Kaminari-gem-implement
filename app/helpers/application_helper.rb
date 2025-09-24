module ApplicationHelper
	def page_path(page)
		url_for(params.permit!.to_h.merge(page: page.number))
	end
end
