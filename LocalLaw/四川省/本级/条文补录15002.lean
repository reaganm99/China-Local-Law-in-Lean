import LocalLaw.ApplicationRoutes

/- 仅核对该分句指定的适用方式。先核实主体、事项、完整地域、版本、其他前提及例外。
“有关规定”等限定须另核所涉部分。可选择参照时，未采用不等于违反义务。
未命中本分句不能推出整部法规不适用。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.ApplicationRoutes

/- 《四川省电信设施建设和保护条例》
https://flk.npc.gov.cn/detail?id=2c90e5ba6200715a01631ee046d24101
原文节选
第二条（节选）　四川省行政区域内电信设施的规划、建设、管理、保护和监督检查等活动，适用本条例。
直接适用与事项核对
-/
def check_6a83c535926b_2 : Rule :=
  ⟨none, "四川省行政区域内电信设施的规划、建设、管理、保护和监督检查等活动", .direct, "本条例", false⟩
theorem rule_6a83c535926b_2 (e : Evidence) :
    review check_6a83c535926b_2 e = expected check_6a83c535926b_2 ↔ applies check_6a83c535926b_2 e :=
  conclusion_iff check_6a83c535926b_2 e
example : tests check_6a83c535926b_2 =
    [.apply, .outside, .pending, .notMatched, .pending, .apply, .apply, .apply, .apply, .apply, .apply] := by rfl

end LocalLaw.Supplement
