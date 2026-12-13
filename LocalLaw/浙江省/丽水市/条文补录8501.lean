import LocalLaw.ApplicationRoutes

/- 仅核对该分句指定的适用方式。先核实主体、事项、完整地域、版本、其他前提及例外。
“有关规定”等限定须另核所涉部分。可选择参照时，未采用不等于违反义务。
未命中本分句不能推出整部法规不适用。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.ApplicationRoutes

/- 《丽水市大窑龙泉窑遗址保护条例》
https://flk.npc.gov.cn/detail?id=ff8080816fbc57c101709a965d552b3a
原文节选
第二条（节选）　大窑龙泉窑遗址的保护、管理、研究和利用，适用本条例。
直接适用与事项核对
-/
def check_81adc6cd3826_2 : Rule :=
  ⟨none, "大窑龙泉窑遗址的保护、管理、研究和利用", .direct, "本条例", false⟩
theorem rule_81adc6cd3826_2 (e : Evidence) :
    review check_81adc6cd3826_2 e = expected check_81adc6cd3826_2 ↔ applies check_81adc6cd3826_2 e :=
  conclusion_iff check_81adc6cd3826_2 e
example : tests check_81adc6cd3826_2 =
    [.apply, .outside, .pending, .notMatched, .pending, .apply, .apply, .apply, .apply, .apply, .apply] := by rfl

/- 《丽水市饮用水水源保护条例》
https://flk.npc.gov.cn/detail?id=ff808181a1cf065401a215bc43292090
原文节选
第二条（节选）　本条例适用于本市行政区域内，通过集中式公共供水系统，向城乡居民提供生活饮用水的地表水水源的保护和监督管理工作。
直接适用与事项核对
-/
def check_e73df4ca2105_2 : Rule :=
  ⟨some "本市行政区域内", "，通过集中式公共供水系统，向城乡居民提供生活饮用水的地表水水源的保护和监督管理工作", .direct, "本条例", false⟩
theorem rule_e73df4ca2105_2 (e : Evidence) :
    review check_e73df4ca2105_2 e = expected check_e73df4ca2105_2 ↔ applies check_e73df4ca2105_2 e :=
  conclusion_iff check_e73df4ca2105_2 e
example : tests check_e73df4ca2105_2 =
    [.apply, .outside, .pending, .notMatched, .pending, .notMatched, .pending, .apply, .apply, .apply, .apply] := by rfl

end LocalLaw.Supplement
