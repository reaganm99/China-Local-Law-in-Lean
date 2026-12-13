import LocalLaw.ApplicationRoutes

/- 仅核对该分句指定的适用方式。先核实主体、事项、完整地域、版本、其他前提及例外。
“有关规定”等限定须另核所涉部分。可选择参照时，未采用不等于违反义务。
未命中本分句不能推出整部法规不适用。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.ApplicationRoutes

/- 《安徽省司法鉴定管理条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016128221ae363fa
原文节选
第二十条（节选）　《司法鉴定人执业证》的使用和延续，适用本条例第十三条的规定。
文内指定范围与直接适用
-/
def check_f750bbe7913a_20 : Rule :=
  ⟨none, "《司法鉴定人执业证》的使用和延续", .direct, "本条例第十三条的规定", false⟩
theorem rule_f750bbe7913a_20 (e : Evidence) :
    review check_f750bbe7913a_20 e = expected check_f750bbe7913a_20 ↔ applies check_f750bbe7913a_20 e :=
  conclusion_iff check_f750bbe7913a_20 e
example : tests check_f750bbe7913a_20 =
    [.apply, .outside, .pending, .notMatched, .pending, .apply, .apply, .apply, .apply, .apply, .apply] := by rfl

end LocalLaw.Supplement
