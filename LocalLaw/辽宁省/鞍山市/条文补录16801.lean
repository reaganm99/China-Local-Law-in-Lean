import LocalLaw.ApplicationRoutes

/- 仅核对该分句指定的适用方式。先核实主体、事项、完整地域、版本、其他前提及例外。
“有关规定”等限定须另核所涉部分。可选择参照时，未采用不等于违反义务。
未命中本分句不能推出整部法规不适用。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.ApplicationRoutes

/- 《鞍山市人民代表大会及其常务委员会立法条例》
https://flk.npc.gov.cn/detail?id=ff808181927f12760196b3fa230b590a
原文节选
第二条（节选）　市人民代表大会及其常务委员会制定、修改、废止和解释地方性法规，以及其他相关立法活动，适用本条例。
独立分句的直接适用与事项核对
-/
def check_f9df89fcc933_2 : Rule :=
  ⟨none, "市人民代表大会及其常务委员会制定、修改、废止和解释地方性法规，以及其他相关立法活动", .direct, "本条例", false⟩
theorem rule_f9df89fcc933_2 (e : Evidence) :
    review check_f9df89fcc933_2 e = expected check_f9df89fcc933_2 ↔ applies check_f9df89fcc933_2 e :=
  conclusion_iff check_f9df89fcc933_2 e
example : tests check_f9df89fcc933_2 =
    [.apply, .outside, .pending, .notMatched, .pending, .apply, .apply, .apply, .apply, .apply, .apply] := by rfl

/- 《鞍山市城镇燃气管理条例》
https://flk.npc.gov.cn/detail?id=ff80818179b2ae250179caf1c98c11b0
原文节选
第二条（节选）　本市行政区域内城镇燃气的规划与建设、经营与使用、设施保护、安全事故预防与处理及相关管理活动，适用本条例。
独立分句的直接适用与事项核对
-/
def check_8474f0cee302_2 : Rule :=
  ⟨some "本市行政区域内", "城镇燃气的规划与建设、经营与使用、设施保护、安全事故预防与处理及相关管理活动", .direct, "本条例", false⟩
theorem rule_8474f0cee302_2 (e : Evidence) :
    review check_8474f0cee302_2 e = expected check_8474f0cee302_2 ↔ applies check_8474f0cee302_2 e :=
  conclusion_iff check_8474f0cee302_2 e
example : tests check_8474f0cee302_2 =
    [.apply, .outside, .pending, .notMatched, .pending, .notMatched, .pending, .apply, .apply, .apply, .apply] := by rfl

end LocalLaw.Supplement
