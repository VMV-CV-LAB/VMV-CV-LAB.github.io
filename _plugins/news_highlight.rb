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
  end
end

Liquid::Template.register_filter(Jekyll::NewsHighlight)
