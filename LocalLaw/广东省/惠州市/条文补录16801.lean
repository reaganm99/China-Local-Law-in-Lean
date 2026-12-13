import LocalLaw.ApplicationRoutes

/- 仅核对该分句指定的适用方式。先核实主体、事项、完整地域、版本、其他前提及例外。
“有关规定”等限定须另核所涉部分。可选择参照时，未采用不等于违反义务。
未命中本分句不能推出整部法规不适用。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.ApplicationRoutes

/- 《惠州市养犬管理条例》
https://flk.npc.gov.cn/detail?id=ff8081818f19d70e018f4d26dbcd0863
原文节选
第二条（节选）　本市行政区域内的养犬行为以及管理活动，适用本条例。
独立分句的直接适用与事项核对
-/
def check_88a671645e71_2 : Rule :=
  ⟨some "本市行政区域内", "的养犬行为以及管理活动", .direct, "本条例", false⟩
theorem rule_88a671645e71_2 (e : Evidence) :
    review check_88a671645e71_2 e = expected check_88a671645e71_2 ↔ applies check_88a671645e71_2 e :=
  conclusion_iff check_88a671645e71_2 e
example : tests check_88a671645e71_2 =
    [.apply, .outside, .pending, .notMatched, .pending, .notMatched, .pending, .apply, .apply, .apply, .apply] := by rfl

/- 《惠州市制定地方性法规条例》
https://flk.npc.gov.cn/detail?id=ff80818191d62db001921cf0c11d542b
原文节选
第二条（节选）　本条例适用于本市地方性法规的制定、修改、废止及其相关活动。
独立分句的直接适用与事项核对
-/
def check_7ec086671e9d_2 : Rule :=
  ⟨none, "本市地方性法规的制定、修改、废止及其相关活动", .direct, "本条例", false⟩
theorem rule_7ec086671e9d_2 (e : Evidence) :
    review check_7ec086671e9d_2 e = expected check_7ec086671e9d_2 ↔ applies check_7ec086671e9d_2 e :=
  conclusion_iff check_7ec086671e9d_2 e
example : tests check_7ec086671e9d_2 =
    [.apply, .outside, .pending, .notMatched, .pending, .apply, .apply, .apply, .apply, .apply, .apply] := by rfl

end LocalLaw.Supplement
