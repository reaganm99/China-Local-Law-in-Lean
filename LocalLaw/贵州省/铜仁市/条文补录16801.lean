import LocalLaw.ApplicationRoutes

/- 仅核对该分句指定的适用方式。先核实主体、事项、完整地域、版本、其他前提及例外。
“有关规定”等限定须另核所涉部分。可选择参照时，未采用不等于违反义务。
未命中本分句不能推出整部法规不适用。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.ApplicationRoutes

/- 《铜仁市中心城区燃放烟花爆竹管理条例》
https://flk.npc.gov.cn/detail?id=ff808081720827070172177d1980069d
原文节选
第二条（节选）　本市中心城区燃放烟花爆竹及相关管理活动适用本条例。
独立分句的直接适用与事项核对
-/
def check_f8ee2873cc6e_2 : Rule :=
  ⟨none, "本市中心城区燃放烟花爆竹及相关管理活动", .direct, "本条例", false⟩
theorem rule_f8ee2873cc6e_2 (e : Evidence) :
    review check_f8ee2873cc6e_2 e = expected check_f8ee2873cc6e_2 ↔ applies check_f8ee2873cc6e_2 e :=
  conclusion_iff check_f8ee2873cc6e_2 e
example : tests check_f8ee2873cc6e_2 =
    [.apply, .outside, .pending, .notMatched, .pending, .apply, .apply, .apply, .apply, .apply, .apply] := by rfl

/- 《铜仁市地方立法条例》
https://flk.npc.gov.cn/detail?id=ff808181927f127601967a7d8a6909fa
原文节选
第二条（节选）　市人民代表大会及其常务委员会制定、修改、废止和解释地方性法规，市人民政府制定的规章的备案审查，以及其他相关立法活动，适用本条例。
独立分句的直接适用与事项核对
-/
def check_dfa8fd5d6c45_2 : Rule :=
  ⟨none, "市人民代表大会及其常务委员会制定、修改、废止和解释地方性法规，市人民政府制定的规章的备案审查，以及其他相关立法活动", .direct, "本条例", false⟩
theorem rule_dfa8fd5d6c45_2 (e : Evidence) :
    review check_dfa8fd5d6c45_2 e = expected check_dfa8fd5d6c45_2 ↔ applies check_dfa8fd5d6c45_2 e :=
  conclusion_iff check_dfa8fd5d6c45_2 e
example : tests check_dfa8fd5d6c45_2 =
    [.apply, .outside, .pending, .notMatched, .pending, .apply, .apply, .apply, .apply, .apply, .apply] := by rfl

end LocalLaw.Supplement
