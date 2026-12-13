import LocalLaw.ApplicationRoutes

/- 仅核对该分句指定的适用方式。先核实主体、事项、完整地域、版本、其他前提及例外。
“有关规定”等限定须另核所涉部分。可选择参照时，未采用不等于违反义务。
未命中本分句不能推出整部法规不适用。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.ApplicationRoutes

/- 《怀化市扬尘污染防治条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54a6401a0b20a03e3379b
原文节选
第二条（节选）　城市规划区以外农村村民在集体土地上的建设活动，不适用本条例。
排除适用与事项核对
-/
def check_0abd37a36a3b_2 : Rule :=
  ⟨none, "城市规划区以外农村村民在集体土地上的建设活动", .exclude, "本条例", false⟩
theorem rule_0abd37a36a3b_2 (e : Evidence) :
    review check_0abd37a36a3b_2 e = expected check_0abd37a36a3b_2 ↔ applies check_0abd37a36a3b_2 e :=
  conclusion_iff check_0abd37a36a3b_2 e
example : tests check_0abd37a36a3b_2 =
    [.excluded, .outside, .pending, .notMatched, .pending, .excluded, .excluded, .excluded, .excluded, .excluded, .excluded] := by rfl

end LocalLaw.Supplement
