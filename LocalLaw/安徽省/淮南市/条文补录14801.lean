import LocalLaw.ApplicationRoutes

/- 仅核对该分句指定的适用方式。先核实主体、事项、完整地域、版本、其他前提及例外。
“有关规定”等限定须另核所涉部分。可选择参照时，未采用不等于违反义务。
未命中本分句不能推出整部法规不适用。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.ApplicationRoutes

/- 《淮南市优化行政审批条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127e7a36e26d3
原文节选
第二条（节选）　本条例适用于本市行政审批的实施、评价和监督活动。
直接适用与事项核对
-/
def check_0e9bc235eedd_2 : Rule :=
  ⟨none, "本市行政审批的实施、评价和监督活动", .direct, "本条例", false⟩
theorem rule_0e9bc235eedd_2 (e : Evidence) :
    review check_0e9bc235eedd_2 e = expected check_0e9bc235eedd_2 ↔ applies check_0e9bc235eedd_2 e :=
  conclusion_iff check_0e9bc235eedd_2 e
example : tests check_0e9bc235eedd_2 =
    [.apply, .outside, .pending, .notMatched, .pending, .apply, .apply, .apply, .apply, .apply, .apply] := by rfl

end LocalLaw.Supplement
