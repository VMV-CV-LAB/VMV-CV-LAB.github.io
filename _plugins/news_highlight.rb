# Liquid filter: wrap the key facts of a news headline in <strong class="hl">…</strong>
# (paper tier, scholarships, prize grades, funded projects, honours).
#   {{ article.headline | news_highlight }}
module Jekyll
  module NewsHighlight
    PATTERN = Regexp.union(
      /CCF\s*[ABC]\s*类\s*(?:期刊|会议)/,                 # CCF A 类期刊 / CCF B类会议
      /中科院\s*(?:SCI\s*)?[一二]区\s*(?:Top\s*)?(?:期刊)?/,  # 中科院一区 Top 期刊
      /高水平期刊/,
      /(?:(?<=荣获)|(?<=获得))[^，,！!。;；]*?奖学金/,       # 荣获国家奖学金 -> 国家奖学金
      /[特一二三]等奖/,                                  # 特等奖 / 三等奖
      /(?<=获批)[^，,！!。;；]+/,                          # 获批…项目
      /(?<=荣获)[^，,！!。;；]+?荣誉称号/                    # 荣获…荣誉称号
    )

    def news_highlight(input)
      input.to_s.gsub(PATTERN) { |m| %(<strong class="hl">#{m.strip}</strong>) }
    end

    # Highlight publication tier / impact factor brackets such as:
    #   (CCF A 类期刊), [CCF A], [中科院SCI一区Top 期刊, IF=11.041]
    PUB_BRACKET = /[\(\[（【]\s*((?:CCF\s*[ABC]|中科院|SCI|IF\s*=)[^\)\]）】]*)\s*[\)\]）】]/

    def pub_highlight(input)
      input.to_s.gsub(PUB_BRACKET) do
        inner = Regexp.last_match(1)
        parts = inner.split(/[,，]/).map(&:strip).reject(&:empty?)
        badges = parts.map do |part|
          cls =
            if part =~ /^CCF\s*[ABC]/i
              'pub-badge is-ccf'
            elsif part =~ /中科院|SCI/i
              'pub-badge is-cas'
            elsif part =~ /^IF\s*=/i
              'pub-badge is-if'
            else
              'pub-badge'
            end
          %(<span class="#{cls}">#{part}</span>)
        end
        %(<span class="pub-badges">#{badges.join(' ')}</span>)
      end
    end
  end
end

Liquid::Template.register_filter(Jekyll::NewsHighlight)
