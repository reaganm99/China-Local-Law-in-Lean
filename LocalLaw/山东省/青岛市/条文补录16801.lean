import LocalLaw.ApplicationRoutes

/- 仅核对该分句指定的适用方式。先核实主体、事项、完整地域、版本、其他前提及例外。
“有关规定”等限定须另核所涉部分。可选择参照时，未采用不等于违反义务。
未命中本分句不能推出整部法规不适用。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.ApplicationRoutes

/- 《青岛市执法责任制工作条例》
https://flk.npc.gov.cn/detail?id=4028abcc6127779301612837102a7693
原文节选
第二条（节选）　本市行政执法机关、司法机关以及法律、法规授权履行行政管理职能的组织(以下统称执法机关)的执法责任制工作，适用本条例。
独立分句的直接适用与事项核对
-/
def check_10df6be815cc_2 : Rule :=
  ⟨none, "本市行政执法机关、司法机关以及法律、法规授权履行行政管理职能的组织(以下统称执法机关)的执法责任制工作", .direct, "本条例", false⟩
theorem rule_10df6be815cc_2 (e : Evidence) :
    review check_10df6be815cc_2 e = expected check_10df6be815cc_2 ↔ applies check_10df6be815cc_2 e :=
  conclusion_iff check_10df6be815cc_2 e
example : tests check_10df6be815cc_2 =
    [.apply, .outside, .pending, .notMatched, .pending, .apply, .apply, .apply, .apply, .apply, .apply] := by rfl

end LocalLaw.Supplement
