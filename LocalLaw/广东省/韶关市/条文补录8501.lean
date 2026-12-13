import LocalLaw.ApplicationRoutes

/- 仅核对该分句指定的适用方式。先核实主体、事项、完整地域、版本、其他前提及例外。
“有关规定”等限定须另核所涉部分。可选择参照时，未采用不等于违反义务。
未命中本分句不能推出整部法规不适用。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.ApplicationRoutes

/- 《韶关市制定地方性法规条例》
https://flk.npc.gov.cn/detail?id=ff808181927f09310193042791086d37
原文节选
第七十条（节选）　市人民代表大会及其常务委员会作出有关地方性法规问题的决定，适用本条例的有关规定。
直接适用与事项核对
-/
def check_a8ca1805338b_70 : Rule :=
  ⟨none, "市人民代表大会及其常务委员会作出有关地方性法规问题的决定", .direct, "本条例的有关规定", true⟩
theorem rule_a8ca1805338b_70 (e : Evidence) :
    review check_a8ca1805338b_70 e = expected check_a8ca1805338b_70 ↔ applies check_a8ca1805338b_70 e :=
  conclusion_iff check_a8ca1805338b_70 e
example : tests check_a8ca1805338b_70 =
    [.apply, .outside, .pending, .notMatched, .pending, .apply, .apply, .notMatched, .pending, .apply, .apply] := by rfl

/- 《韶关市燃气管理条例》
https://flk.npc.gov.cn/detail?id=ff8081819b697249019bda5fc4cd6f6b
原文节选
第二条（节选）　沼气、秸秆气的生产和使用不适用本条例。
排除适用与事项核对
-/
def check_696130ab9e2d_2 : Rule :=
  ⟨none, "沼气、秸秆气的生产和使用", .exclude, "本条例", false⟩
theorem rule_696130ab9e2d_2 (e : Evidence) :
    review check_696130ab9e2d_2 e = expected check_696130ab9e2d_2 ↔ applies check_696130ab9e2d_2 e :=
  conclusion_iff check_696130ab9e2d_2 e
example : tests check_696130ab9e2d_2 =
    [.excluded, .outside, .pending, .notMatched, .pending, .excluded, .excluded, .excluded, .excluded, .excluded, .excluded] := by rfl

/- 《韶关市珠玑古巷保护条例》
https://flk.npc.gov.cn/detail?id=ff8081818f19d612018f4cec938161b5
原文节选
第二条（节选）　本条例适用于珠玑古巷历史文化资源的保护、管理、利用等活动。
直接适用与事项核对
-/
def check_53ddcadd0308_2 : Rule :=
  ⟨none, "珠玑古巷历史文化资源的保护、管理、利用等活动", .direct, "本条例", false⟩
theorem rule_53ddcadd0308_2 (e : Evidence) :
    review check_53ddcadd0308_2 e = expected check_53ddcadd0308_2 ↔ applies check_53ddcadd0308_2 e :=
  conclusion_iff check_53ddcadd0308_2 e
example : tests check_53ddcadd0308_2 =
    [.apply, .outside, .pending, .notMatched, .pending, .apply, .apply, .apply, .apply, .apply, .apply] := by rfl

end LocalLaw.Supplement
