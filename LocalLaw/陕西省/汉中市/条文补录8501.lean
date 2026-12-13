import LocalLaw.ApplicationRoutes

/- 仅核对该分句指定的适用方式。先核实主体、事项、完整地域、版本、其他前提及例外。
“有关规定”等限定须另核所涉部分。可选择参照时，未采用不等于违反义务。
未命中本分句不能推出整部法规不适用。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.ApplicationRoutes

/- 《汉中市地方立法条例》
https://flk.npc.gov.cn/detail?id=ff8081819150415e0191925875743d89
原文节选
第六十六条（节选）　市人民代表大会及其常务委员会作出的法规性决定，适用本条例有关规定。
直接适用与事项核对
-/
def check_38e1a8e9af7a_66 : Rule :=
  ⟨none, "市人民代表大会及其常务委员会作出的法规性决定", .direct, "本条例有关规定", true⟩
theorem rule_38e1a8e9af7a_66 (e : Evidence) :
    review check_38e1a8e9af7a_66 e = expected check_38e1a8e9af7a_66 ↔ applies check_38e1a8e9af7a_66 e :=
  conclusion_iff check_38e1a8e9af7a_66 e
example : tests check_38e1a8e9af7a_66 =
    [.apply, .outside, .pending, .notMatched, .pending, .apply, .apply, .notMatched, .pending, .apply, .apply] := by rfl

/- 《汉中市张骞墓保护条例》
https://flk.npc.gov.cn/detail?id=ff8081819fad4019019fd6813e2c4c68
原文节选
第二条（节选）　本条例适用于张骞墓的保护管理、考古发掘、科学研究、展示利用、参观游览和生产建设等活动。
直接适用与事项核对
-/
def check_cdf153830a86_2 : Rule :=
  ⟨none, "张骞墓的保护管理、考古发掘、科学研究、展示利用、参观游览和生产建设等活动", .direct, "本条例", false⟩
theorem rule_cdf153830a86_2 (e : Evidence) :
    review check_cdf153830a86_2 e = expected check_cdf153830a86_2 ↔ applies check_cdf153830a86_2 e :=
  conclusion_iff check_cdf153830a86_2 e
example : tests check_cdf153830a86_2 =
    [.apply, .outside, .pending, .notMatched, .pending, .apply, .apply, .apply, .apply, .apply, .apply] := by rfl

end LocalLaw.Supplement
