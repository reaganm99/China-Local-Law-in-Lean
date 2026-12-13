import LocalLaw.ApplicationRoutes

/- 仅核对该分句指定的适用方式。先核实主体、事项、完整地域、版本、其他前提及例外。
“有关规定”等限定须另核所涉部分。可选择参照时，未采用不等于违反义务。
未命中本分句不能推出整部法规不适用。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.ApplicationRoutes

/- 《大连高新技术产业园区条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127f89f12393d
原文节选
第三条（节选）　本条例适用于高新区的单位和个人，以及高新区以外的单位和个人从事与本条例相关的活动。
本地文件明列的适用事项或地域
-/
def check_6a15cea3ea74_3 : Rule :=
  ⟨none, "高新区的单位和个人，以及高新区以外的单位和个人从事与本条例相关的活动", .direct, "本条例", false⟩
theorem rule_6a15cea3ea74_3 (e : Evidence) :
    review check_6a15cea3ea74_3 e = expected check_6a15cea3ea74_3 ↔ applies check_6a15cea3ea74_3 e :=
  conclusion_iff check_6a15cea3ea74_3 e
example : tests check_6a15cea3ea74_3 =
    [.apply, .outside, .pending, .notMatched, .pending, .apply, .apply, .apply, .apply, .apply, .apply] := by rfl

end LocalLaw.Supplement
