import LocalLaw.ApplicationRoutes

/- 仅核对该分句指定的适用方式。先核实主体、事项、完整地域、版本、其他前提及例外。
“有关规定”等限定须另核所涉部分。可选择参照时，未采用不等于违反义务。
未命中本分句不能推出整部法规不适用。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.ApplicationRoutes

/- 《百色市立法条例》
https://flk.npc.gov.cn/detail?id=ff8081819b5e239c019b684d02c22acc
原文节选
第二条（节选）　本市地方性法规的制定、修改、解释和废止，以及市人民政府规章的备案和审查，适用本条例。
独立分句的直接适用与事项核对
-/
def check_a34a827487c2_2 : Rule :=
  ⟨none, "本市地方性法规的制定、修改、解释和废止，以及市人民政府规章的备案和审查", .direct, "本条例", false⟩
theorem rule_a34a827487c2_2 (e : Evidence) :
    review check_a34a827487c2_2 e = expected check_a34a827487c2_2 ↔ applies check_a34a827487c2_2 e :=
  conclusion_iff check_a34a827487c2_2 e
example : tests check_a34a827487c2_2 =
    [.apply, .outside, .pending, .notMatched, .pending, .apply, .apply, .apply, .apply, .apply, .apply] := by rfl

end LocalLaw.Supplement
