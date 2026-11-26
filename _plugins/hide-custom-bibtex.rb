module Jekyll
  module HideCustomBibtex
    def hideCustomBibtex(input)
	    keywords = @context.registers[:site].config['filtered_bibtex_keywords']

	    keywords.each do |keyword|
		    input = input.gsub(/^\s*#{Regexp.escape(keyword)}\s*=.*$\n/, '')
	    end

      # Clean superscripts in author lists
      input = input.gsub(/^.*\bauthor\b *= *\{.*$\n/) { |line| line.gsub(/[*†‡§¶‖&^]/, '') }

      # drop the comma left behind when the last field was filtered out
      input = input.sub(/,(\s*\n\}\s*)\z/, '\1')

      return input
    end
  end
end

Liquid::Template.register_filter(Jekyll::HideCustomBibtex)
