import LocalLaw.ApplicationRoutes

/- 仅核对该分句指定的适用方式。先核实主体、事项、完整地域、版本、其他前提及例外。
“有关规定”等限定须另核所涉部分。可选择参照时，未采用不等于违反义务。
未命中本分句不能推出整部法规不适用。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.ApplicationRoutes

/- 《日喀则市城市管理条例》
https://flk.npc.gov.cn/detail?id=ff808181971b83ab01979a94b24a66d8
原文节选
第二条（节选）　市、县城市建成区内的管理活动适用本条例。
直接适用与事项核对
-/
def check_1dd3474418d0_2 : Rule :=
  ⟨none, "市、县城市建成区内的管理活动", .direct, "本条例", false⟩
theorem rule_1dd3474418d0_2 (e : Evidence) :
    review check_1dd3474418d0_2 e = expected check_1dd3474418d0_2 ↔ applies check_1dd3474418d0_2 e :=
  conclusion_iff check_1dd3474418d0_2 e
example : tests check_1dd3474418d0_2 =
    [.apply, .outside, .pending, .notMatched, .pending, .apply, .apply, .apply, .apply, .apply, .apply] := by rfl

/- 《日喀则市城镇供水用水条例》
https://flk.npc.gov.cn/detail?id=ff808181989c88400198a7a9348b07be
原文节选
第二条（节选）　本条例适用于本市城市建成区和县人民政府所在地建成区供水用水相关管理活动。
直接适用与事项核对
-/
def check_ce05725505c1_2 : Rule :=
  ⟨none, "本市城市建成区和县人民政府所在地建成区供水用水相关管理活动", .direct, "本条例", false⟩
theorem rule_ce05725505c1_2 (e : Evidence) :
    review check_ce05725505c1_2 e = expected check_ce05725505c1_2 ↔ applies check_ce05725505c1_2 e :=
  conclusion_iff check_ce05725505c1_2 e
example : tests check_ce05725505c1_2 =
    [.apply, .outside, .pending, .notMatched, .pending, .apply, .apply, .apply, .apply, .apply, .apply] := by rfl

end LocalLaw.Supplement
