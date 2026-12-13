import LocalLaw.ApplicationRoutes

/- 仅核对该分句指定的适用方式。先核实主体、事项、完整地域、版本、其他前提及例外。
“有关规定”等限定须另核所涉部分。可选择参照时，未采用不等于违反义务。
未命中本分句不能推出整部法规不适用。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.ApplicationRoutes

/- 《清远市制定地方性法规条例》
https://flk.npc.gov.cn/detail?id=ff8081818f19d612018f4d1b5aa1636f
原文节选
第二条（节选）　本条例适用于本市地方性法规的制定、修改和废止。
独立分句的直接适用与事项核对
-/
def check_90a8829823c6_2 : Rule :=
  ⟨none, "本市地方性法规的制定、修改和废止", .direct, "本条例", false⟩
theorem rule_90a8829823c6_2 (e : Evidence) :
    review check_90a8829823c6_2 e = expected check_90a8829823c6_2 ↔ applies check_90a8829823c6_2 e :=
  conclusion_iff check_90a8829823c6_2 e
example : tests check_90a8829823c6_2 =
    [.apply, .outside, .pending, .notMatched, .pending, .apply, .apply, .apply, .apply, .apply, .apply] := by rfl

end LocalLaw.Supplement
