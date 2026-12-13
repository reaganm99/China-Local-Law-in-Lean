import LocalLaw.ApplicationRoutes

/- 仅核对该分句指定的适用方式。先核实主体、事项、完整地域、版本、其他前提及例外。
“有关规定”等限定须另核所涉部分。可选择参照时，未采用不等于违反义务。
未命中本分句不能推出整部法规不适用。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.ApplicationRoutes

/- 《淮北市电梯安全条例》
https://flk.npc.gov.cn/detail?id=2c90e5ba65c68cf70167e306af0b451c
原文节选
第二条（节选）　本条例适用于本市行政区域内电梯的生产（包括设计、制造、安装、改造、修理）、经营、使用、维护保养、检验检测及其监督管理。
独立分句的直接适用与事项核对
-/
def check_daae9d32e122_2 : Rule :=
  ⟨some "本市行政区域内", "电梯的生产（包括设计、制造、安装、改造、修理）、经营、使用、维护保养、检验检测及其监督管理", .direct, "本条例", false⟩
theorem rule_daae9d32e122_2 (e : Evidence) :
    review check_daae9d32e122_2 e = expected check_daae9d32e122_2 ↔ applies check_daae9d32e122_2 e :=
  conclusion_iff check_daae9d32e122_2 e
example : tests check_daae9d32e122_2 =
    [.apply, .outside, .pending, .notMatched, .pending, .notMatched, .pending, .apply, .apply, .apply, .apply] := by rfl

end LocalLaw.Supplement
