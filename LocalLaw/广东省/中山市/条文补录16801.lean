import LocalLaw.ApplicationRoutes

/- 仅核对该分句指定的适用方式。先核实主体、事项、完整地域、版本、其他前提及例外。
“有关规定”等限定须另核所涉部分。可选择参照时，未采用不等于违反义务。
未命中本分句不能推出整部法规不适用。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.ApplicationRoutes

/- 《中山市制定地方性法规条例》
https://flk.npc.gov.cn/detail?id=ff80818191d62db001921ce7672c53cc
原文节选
第二条（节选）　本条例适用于中山市地方性法规的制定、修改和废止。
独立分句的直接适用与事项核对
-/
def check_b88b5d80b6ad_2 : Rule :=
  ⟨none, "中山市地方性法规的制定、修改和废止", .direct, "本条例", false⟩
theorem rule_b88b5d80b6ad_2 (e : Evidence) :
    review check_b88b5d80b6ad_2 e = expected check_b88b5d80b6ad_2 ↔ applies check_b88b5d80b6ad_2 e :=
  conclusion_iff check_b88b5d80b6ad_2 e
example : tests check_b88b5d80b6ad_2 =
    [.apply, .outside, .pending, .notMatched, .pending, .apply, .apply, .apply, .apply, .apply, .apply] := by rfl

end LocalLaw.Supplement
