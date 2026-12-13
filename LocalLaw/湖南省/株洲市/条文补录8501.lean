import LocalLaw.ApplicationRoutes

/- 仅核对该分句指定的适用方式。先核实主体、事项、完整地域、版本、其他前提及例外。
“有关规定”等限定须另核所涉部分。可选择参照时，未采用不等于违反义务。
未命中本分句不能推出整部法规不适用。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.ApplicationRoutes

/- 《株洲市农村村庄规划建设管理条例》
https://flk.npc.gov.cn/detail?id=ff808181a1440cda01a18aa775c2512b
原文节选
第二条（节选）　城镇开发边界、自然保护区、风景名胜区范围内的村庄和历史文化名村不适用本条例。
排除适用与事项核对
-/
def check_ae0edef0af31_2 : Rule :=
  ⟨none, "城镇开发边界、自然保护区、风景名胜区范围内的村庄和历史文化名村", .exclude, "本条例", false⟩
theorem rule_ae0edef0af31_2 (e : Evidence) :
    review check_ae0edef0af31_2 e = expected check_ae0edef0af31_2 ↔ applies check_ae0edef0af31_2 e :=
  conclusion_iff check_ae0edef0af31_2 e
example : tests check_ae0edef0af31_2 =
    [.excluded, .outside, .pending, .notMatched, .pending, .excluded, .excluded, .excluded, .excluded, .excluded, .excluded] := by rfl

/- 《株洲市大气污染协同防治条例》
https://flk.npc.gov.cn/detail?id=ff808181927f127601951d7c14835997
原文节选
第二条（节选）　本市与萍乡市开展区域大气污染协同防治以及本市行政区域内有关部门之间开展大气污染协同防治适用本条例。
直接适用与事项核对
-/
def check_df2181ab4a52_2 : Rule :=
  ⟨none, "本市与萍乡市开展区域大气污染协同防治以及本市行政区域内有关部门之间开展大气污染协同防治", .direct, "本条例", false⟩
theorem rule_df2181ab4a52_2 (e : Evidence) :
    review check_df2181ab4a52_2 e = expected check_df2181ab4a52_2 ↔ applies check_df2181ab4a52_2 e :=
  conclusion_iff check_df2181ab4a52_2 e
example : tests check_df2181ab4a52_2 =
    [.apply, .outside, .pending, .notMatched, .pending, .apply, .apply, .apply, .apply, .apply, .apply] := by rfl

end LocalLaw.Supplement
