import LocalLaw.ApplicationRoutes

/- 仅核对该分句指定的适用方式。先核实主体、事项、完整地域、版本、其他前提及例外。
“有关规定”等限定须另核所涉部分。可选择参照时，未采用不等于违反义务。
未命中本分句不能推出整部法规不适用。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.ApplicationRoutes

/- 《锦州市人民代表大会及其常务委员会立法条例》
https://flk.npc.gov.cn/detail?id=ff8081818f19d612018fa5a5e62435a7
原文节选
第二条（节选）　市人民代表大会及其常务委员会制定、修改、废止和解释地方性法规，以及其他相关立法活动，适用本条例。
独立分句的直接适用与事项核对
-/
def check_66e50e816a9c_2 : Rule :=
  ⟨none, "市人民代表大会及其常务委员会制定、修改、废止和解释地方性法规，以及其他相关立法活动", .direct, "本条例", false⟩
theorem rule_66e50e816a9c_2 (e : Evidence) :
    review check_66e50e816a9c_2 e = expected check_66e50e816a9c_2 ↔ applies check_66e50e816a9c_2 e :=
  conclusion_iff check_66e50e816a9c_2 e
example : tests check_66e50e816a9c_2 =
    [.apply, .outside, .pending, .notMatched, .pending, .apply, .apply, .apply, .apply, .apply, .apply] := by rfl

/- 《锦州市森林防火条例》
https://flk.npc.gov.cn/detail?id=ff808181927f0e7b019469e09da86dda
原文节选
第二条（节选）　本条例适用于本市行政区域内森林火灾的预防和扑救。
独立分句的直接适用与事项核对
-/
def check_05dff3cf953a_2 : Rule :=
  ⟨some "本市行政区域内", "森林火灾的预防和扑救", .direct, "本条例", false⟩
theorem rule_05dff3cf953a_2 (e : Evidence) :
    review check_05dff3cf953a_2 e = expected check_05dff3cf953a_2 ↔ applies check_05dff3cf953a_2 e :=
  conclusion_iff check_05dff3cf953a_2 e
example : tests check_05dff3cf953a_2 =
    [.apply, .outside, .pending, .notMatched, .pending, .notMatched, .pending, .apply, .apply, .apply, .apply] := by rfl

end LocalLaw.Supplement
