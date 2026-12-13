import LocalLaw.ApplicationRoutes

/- 仅核对该分句指定的适用方式。先核实主体、事项、完整地域、版本、其他前提及例外。
“有关规定”等限定须另核所涉部分。可选择参照时，未采用不等于违反义务。
未命中本分句不能推出整部法规不适用。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.ApplicationRoutes

/- 《运城市电梯安全管理条例》
https://flk.npc.gov.cn/detail?id=ff8081819e48b44c019e872ba75944d8
原文节选
第二条（节选）　本市行政区域内电梯的生产（含设计、制造、安装、改造、修理）、使用、维护保养、检验、检测、应急处置和电梯安全的监督管理，适用本条例。
本地文件明列的适用事项或地域
-/
def check_06d3b005f081_2 : Rule :=
  ⟨some "本市行政区域内", "电梯的生产（含设计、制造、安装、改造、修理）、使用、维护保养、检验、检测、应急处置和电梯安全的监督管理", .direct, "本条例", false⟩
theorem rule_06d3b005f081_2 (e : Evidence) :
    review check_06d3b005f081_2 e = expected check_06d3b005f081_2 ↔ applies check_06d3b005f081_2 e :=
  conclusion_iff check_06d3b005f081_2 e
example : tests check_06d3b005f081_2 =
    [.apply, .outside, .pending, .notMatched, .pending, .notMatched, .pending, .apply, .apply, .apply, .apply] := by rfl

end LocalLaw.Supplement
