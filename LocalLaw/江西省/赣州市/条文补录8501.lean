import LocalLaw.ApplicationRoutes

/- 仅核对该分句指定的适用方式。先核实主体、事项、完整地域、版本、其他前提及例外。
“有关规定”等限定须另核所涉部分。可选择参照时，未采用不等于违反义务。
未命中本分句不能推出整部法规不适用。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.ApplicationRoutes

/- 《赣州市农村住房建设管理条例》
https://flk.npc.gov.cn/detail?id=ff808181842c261c018538ff6c994235
原文节选
第二条（节选）　本市行政区域内国土空间规划划定的城镇开发边界以外的农村集体所有土地上，新建、改建、扩建农村住房及其监督管理等活动，适用本条例。
直接适用与事项核对
-/
def check_714b3f54f059_2 : Rule :=
  ⟨some "本市行政区域内", "国土空间规划划定的城镇开发边界以外的农村集体所有土地上，新建、改建、扩建农村住房及其监督管理等活动", .direct, "本条例", false⟩
theorem rule_714b3f54f059_2 (e : Evidence) :
    review check_714b3f54f059_2 e = expected check_714b3f54f059_2 ↔ applies check_714b3f54f059_2 e :=
  conclusion_iff check_714b3f54f059_2 e
example : tests check_714b3f54f059_2 =
    [.apply, .outside, .pending, .notMatched, .pending, .notMatched, .pending, .apply, .apply, .apply, .apply] := by rfl

/- 《赣州市城市道路车辆通行管理规定》
https://flk.npc.gov.cn/detail?id=ff808181a1cf04ce01a1ec5ef54b6f09
原文节选
第二条（节选）　本市城市化管理区域内的道路车辆通行管理，适用本规定。
直接适用与事项核对
-/
def check_ea365291c51e_2 : Rule :=
  ⟨none, "本市城市化管理区域内的道路车辆通行管理", .direct, "本规定", false⟩
theorem rule_ea365291c51e_2 (e : Evidence) :
    review check_ea365291c51e_2 e = expected check_ea365291c51e_2 ↔ applies check_ea365291c51e_2 e :=
  conclusion_iff check_ea365291c51e_2 e
example : tests check_ea365291c51e_2 =
    [.apply, .outside, .pending, .notMatched, .pending, .apply, .apply, .apply, .apply, .apply, .apply] := by rfl

/- 《赣州市燃气管理条例》
https://flk.npc.gov.cn/detail?id=ff8081817ddb134a017ddbe0472001e8
原文节选
第二条（节选）　本市行政区域内燃气发展规划与设施建设、燃气经营与服务、燃气使用、燃气安全管理与应急处置以及相关管理活动，适用本条例。
直接适用与事项核对
-/
def check_0193af348d4b_2 : Rule :=
  ⟨some "本市行政区域内", "燃气发展规划与设施建设、燃气经营与服务、燃气使用、燃气安全管理与应急处置以及相关管理活动", .direct, "本条例", false⟩
theorem rule_0193af348d4b_2 (e : Evidence) :
    review check_0193af348d4b_2 e = expected check_0193af348d4b_2 ↔ applies check_0193af348d4b_2 e :=
  conclusion_iff check_0193af348d4b_2 e
example : tests check_0193af348d4b_2 =
    [.apply, .outside, .pending, .notMatched, .pending, .notMatched, .pending, .apply, .apply, .apply, .apply] := by rfl

end LocalLaw.Supplement
