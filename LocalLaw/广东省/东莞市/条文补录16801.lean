import LocalLaw.ApplicationRoutes

/- 仅核对该分句指定的适用方式。先核实主体、事项、完整地域、版本、其他前提及例外。
“有关规定”等限定须另核所涉部分。可选择参照时，未采用不等于违反义务。
未命中本分句不能推出整部法规不适用。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.ApplicationRoutes

/- 《东莞市养犬管理条例》
https://flk.npc.gov.cn/detail?id=ff8081818364d90301838e118d046e33
原文节选
第二条（节选）　本市行政区域内的养犬行为以及养犬管理活动，适用本条例。
独立分句的直接适用与事项核对
-/
def check_f7977615917f_2 : Rule :=
  ⟨some "本市行政区域内", "的养犬行为以及养犬管理活动", .direct, "本条例", false⟩
theorem rule_f7977615917f_2 (e : Evidence) :
    review check_f7977615917f_2 e = expected check_f7977615917f_2 ↔ applies check_f7977615917f_2 e :=
  conclusion_iff check_f7977615917f_2 e
example : tests check_f7977615917f_2 =
    [.apply, .outside, .pending, .notMatched, .pending, .notMatched, .pending, .apply, .apply, .apply, .apply] := by rfl

/- 《东莞市制定地方性法规条例》
https://flk.npc.gov.cn/detail?id=ff8081819014ec3f01905cbf99bd4bdb
原文节选
第二条（节选）　本市地方性法规的制定、修改、废止、解释及相关活动，适用本条例。
独立分句的直接适用与事项核对
-/
def check_77da23ff9927_2 : Rule :=
  ⟨none, "本市地方性法规的制定、修改、废止、解释及相关活动", .direct, "本条例", false⟩
theorem rule_77da23ff9927_2 (e : Evidence) :
    review check_77da23ff9927_2 e = expected check_77da23ff9927_2 ↔ applies check_77da23ff9927_2 e :=
  conclusion_iff check_77da23ff9927_2 e
example : tests check_77da23ff9927_2 =
    [.apply, .outside, .pending, .notMatched, .pending, .apply, .apply, .apply, .apply, .apply, .apply] := by rfl

end LocalLaw.Supplement
