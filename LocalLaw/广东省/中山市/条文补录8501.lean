import LocalLaw.ApplicationRoutes

/- 仅核对该分句指定的适用方式。先核实主体、事项、完整地域、版本、其他前提及例外。
“有关规定”等限定须另核所涉部分。可选择参照时，未采用不等于违反义务。
未命中本分句不能推出整部法规不适用。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.ApplicationRoutes

/- 《中山市中山特色菜产业发展促进条例》
https://flk.npc.gov.cn/detail?id=ff8081819dba131e019dd742fa8f3fe6
原文节选
第二条（节选）　本条例适用于在本市行政区域内从事中山特色菜的产业促进、制作技艺和文化传承、人才培养、品牌建设、市场推广、交流合作，以及相关的农产品种植、养殖和加工等活动。
直接适用与事项核对
-/
def check_684f81028ada_2 : Rule :=
  ⟨some "在本市行政区域内", "从事中山特色菜的产业促进、制作技艺和文化传承、人才培养、品牌建设、市场推广、交流合作，以及相关的农产品种植、养殖和加工等活动", .direct, "本条例", false⟩
theorem rule_684f81028ada_2 (e : Evidence) :
    review check_684f81028ada_2 e = expected check_684f81028ada_2 ↔ applies check_684f81028ada_2 e :=
  conclusion_iff check_684f81028ada_2 e
example : tests check_684f81028ada_2 =
    [.apply, .outside, .pending, .notMatched, .pending, .notMatched, .pending, .apply, .apply, .apply, .apply] := by rfl

/- 《中山市固体废物污染防治区域协同规定》
https://flk.npc.gov.cn/detail?id=ff8081819b697220019bda55862342ef
原文节选
第二条（节选）　本规定适用于本市与珠海市、江门市固体废物污染协同防治及有关活动。
直接适用与事项核对
-/
def check_aaae104b5097_2 : Rule :=
  ⟨none, "本市与珠海市、江门市固体废物污染协同防治及有关活动", .direct, "本规定", false⟩
theorem rule_aaae104b5097_2 (e : Evidence) :
    review check_aaae104b5097_2 e = expected check_aaae104b5097_2 ↔ applies check_aaae104b5097_2 e :=
  conclusion_iff check_aaae104b5097_2 e
example : tests check_aaae104b5097_2 =
    [.apply, .outside, .pending, .notMatched, .pending, .apply, .apply, .apply, .apply, .apply, .apply] := by rfl

end LocalLaw.Supplement
