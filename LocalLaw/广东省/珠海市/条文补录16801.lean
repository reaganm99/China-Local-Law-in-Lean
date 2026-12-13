import LocalLaw.ApplicationRoutes

/- 仅核对该分句指定的适用方式。先核实主体、事项、完整地域、版本、其他前提及例外。
“有关规定”等限定须另核所涉部分。可选择参照时，未采用不等于违反义务。
未命中本分句不能推出整部法规不适用。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.ApplicationRoutes

/- 《珠海市妇女权益保障条例》
https://flk.npc.gov.cn/detail?id=ff8081817e8f9b80017e9547436f329b
原文节选
第二条（节选）　本条例适用于本市行政区域。
独立分句的直接适用与事项核对
-/
def check_ccfc7a60feb6_2 : Rule :=
  ⟨none, "本市行政区域", .direct, "本条例", false⟩
theorem rule_ccfc7a60feb6_2 (e : Evidence) :
    review check_ccfc7a60feb6_2 e = expected check_ccfc7a60feb6_2 ↔ applies check_ccfc7a60feb6_2 e :=
  conclusion_iff check_ccfc7a60feb6_2 e
example : tests check_ccfc7a60feb6_2 =
    [.apply, .outside, .pending, .notMatched, .pending, .apply, .apply, .apply, .apply, .apply, .apply] := by rfl

end LocalLaw.Supplement
