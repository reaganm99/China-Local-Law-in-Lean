import LocalLaw.ApplicationRoutes

/- 仅核对该分句指定的适用方式。先核实主体、事项、完整地域、版本、其他前提及例外。
“有关规定”等限定须另核所涉部分。可选择参照时，未采用不等于违反义务。
未命中本分句不能推出整部法规不适用。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.ApplicationRoutes

/- 《新疆维吾尔自治区实施《中华人民共和国村民委员会组织法》办法》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016128877f093ee1
原文节选
第二十八条（节选）　村民委员会成员、村务监督委员会成员、村民小组组长的选举，适用《新疆维吾尔自治区村民委员会选举办法》的规定。
文内指定范围与直接适用
-/
def check_e86281f5d44d_28 : Rule :=
  ⟨none, "村民委员会成员、村务监督委员会成员、村民小组组长的选举", .direct, "《新疆维吾尔自治区村民委员会选举办法》的规定", false⟩
theorem rule_e86281f5d44d_28 (e : Evidence) :
    review check_e86281f5d44d_28 e = expected check_e86281f5d44d_28 ↔ applies check_e86281f5d44d_28 e :=
  conclusion_iff check_e86281f5d44d_28 e
example : tests check_e86281f5d44d_28 =
    [.apply, .outside, .pending, .notMatched, .pending, .apply, .apply, .apply, .apply, .apply, .apply] := by rfl

end LocalLaw.Supplement
