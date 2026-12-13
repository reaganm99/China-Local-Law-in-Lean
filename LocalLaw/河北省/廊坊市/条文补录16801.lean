import LocalLaw.ApplicationRoutes

/- 仅核对该分句指定的适用方式。先核实主体、事项、完整地域、版本、其他前提及例外。
“有关规定”等限定须另核所涉部分。可选择参照时，未采用不等于违反义务。
未命中本分句不能推出整部法规不适用。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.ApplicationRoutes

/- 《廊坊市院前医疗急救服务条例》
https://flk.npc.gov.cn/detail?id=ff808081752b7d4301756e26f62e3fa9
原文节选
第二条（节选）　本市行政区域内的院前医疗急救服务及其监督管理适用本条例。
独立分句的直接适用与事项核对
-/
def check_47fff0524dc5_2 : Rule :=
  ⟨some "本市行政区域内", "的院前医疗急救服务及其监督管理", .direct, "本条例", false⟩
theorem rule_47fff0524dc5_2 (e : Evidence) :
    review check_47fff0524dc5_2 e = expected check_47fff0524dc5_2 ↔ applies check_47fff0524dc5_2 e :=
  conclusion_iff check_47fff0524dc5_2 e
example : tests check_47fff0524dc5_2 =
    [.apply, .outside, .pending, .notMatched, .pending, .notMatched, .pending, .apply, .apply, .apply, .apply] := by rfl

end LocalLaw.Supplement
