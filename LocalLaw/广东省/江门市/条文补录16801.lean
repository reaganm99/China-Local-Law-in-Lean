import LocalLaw.ApplicationRoutes

/- 仅核对该分句指定的适用方式。先核实主体、事项、完整地域、版本、其他前提及例外。
“有关规定”等限定须另核所涉部分。可选择参照时，未采用不等于违反义务。
未命中本分句不能推出整部法规不适用。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.ApplicationRoutes

/- 《江门市制定地方性法规条例》
https://flk.npc.gov.cn/detail?id=ff808181927f09310193046cd246710d
原文节选
第二条（节选）　本条例适用于本市地方性法规的制定、修改和废止。
独立分句的直接适用与事项核对
-/
def check_3fd52927ae36_2 : Rule :=
  ⟨none, "本市地方性法规的制定、修改和废止", .direct, "本条例", false⟩
theorem rule_3fd52927ae36_2 (e : Evidence) :
    review check_3fd52927ae36_2 e = expected check_3fd52927ae36_2 ↔ applies check_3fd52927ae36_2 e :=
  conclusion_iff check_3fd52927ae36_2 e
example : tests check_3fd52927ae36_2 =
    [.apply, .outside, .pending, .notMatched, .pending, .apply, .apply, .apply, .apply, .apply, .apply] := by rfl

end LocalLaw.Supplement
