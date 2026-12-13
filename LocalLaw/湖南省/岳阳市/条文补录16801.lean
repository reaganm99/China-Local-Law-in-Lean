import LocalLaw.ApplicationRoutes

/- 仅核对该分句指定的适用方式。先核实主体、事项、完整地域、版本、其他前提及例外。
“有关规定”等限定须另核所涉部分。可选择参照时，未采用不等于违反义务。
未命中本分句不能推出整部法规不适用。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.ApplicationRoutes

/- 《岳阳市铁山水库饮用水水源保护条例》
https://flk.npc.gov.cn/detail?id=ff8081818b6b8423018b84e338d95652
原文节选
第二条（节选）　本条例适用于铁山水库饮用水水源保护区范围内的饮用水水源保护工作。
独立分句的直接适用与事项核对
-/
def check_827314f744c9_2 : Rule :=
  ⟨none, "铁山水库饮用水水源保护区范围内的饮用水水源保护工作", .direct, "本条例", false⟩
theorem rule_827314f744c9_2 (e : Evidence) :
    review check_827314f744c9_2 e = expected check_827314f744c9_2 ↔ applies check_827314f744c9_2 e :=
  conclusion_iff check_827314f744c9_2 e
example : tests check_827314f744c9_2 =
    [.apply, .outside, .pending, .notMatched, .pending, .apply, .apply, .apply, .apply, .apply, .apply] := by rfl

end LocalLaw.Supplement
