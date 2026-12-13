import LocalLaw.ApplicationRoutes

/- 仅核对该分句指定的适用方式。先核实主体、事项、完整地域、版本、其他前提及例外。
“有关规定”等限定须另核所涉部分。可选择参照时，未采用不等于违反义务。
未命中本分句不能推出整部法规不适用。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.ApplicationRoutes

/- 《鹤壁市城市市容和环境卫生管理条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff541ea01a06f1ef9945413
原文节选
第二条（节选）　本条例适用于本市市区建成区以及市、县（区）人民政府划定并公布实行城市化管理的其他区域的市容和环境卫生管理活动。
直接适用与事项核对
-/
def check_c9df224107f8_2 : Rule :=
  ⟨none, "本市市区建成区以及市、县（区）人民政府划定并公布实行城市化管理的其他区域的市容和环境卫生管理活动", .direct, "本条例", false⟩
theorem rule_c9df224107f8_2 (e : Evidence) :
    review check_c9df224107f8_2 e = expected check_c9df224107f8_2 ↔ applies check_c9df224107f8_2 e :=
  conclusion_iff check_c9df224107f8_2 e
example : tests check_c9df224107f8_2 =
    [.apply, .outside, .pending, .notMatched, .pending, .apply, .apply, .apply, .apply, .apply, .apply] := by rfl

/- 《鹤壁市浚县古城保护条例》
https://flk.npc.gov.cn/detail?id=ff808081752b7d43017670d4c2b60463
原文节选
第二条（节选）　浚县古城的保护、规划、管理、利用等活动，适用本条例。
直接适用与事项核对
-/
def check_a41118621cb2_2 : Rule :=
  ⟨none, "浚县古城的保护、规划、管理、利用等活动", .direct, "本条例", false⟩
theorem rule_a41118621cb2_2 (e : Evidence) :
    review check_a41118621cb2_2 e = expected check_a41118621cb2_2 ↔ applies check_a41118621cb2_2 e :=
  conclusion_iff check_a41118621cb2_2 e
example : tests check_a41118621cb2_2 =
    [.apply, .outside, .pending, .notMatched, .pending, .apply, .apply, .apply, .apply, .apply, .apply] := by rfl

/- 《鹤壁市淇河保护条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54a6401a06f1a0b212281
原文节选
第二条（节选）　本市淇河区域内的规划、建设、保护、利用等活动，适用本条例。
直接适用与事项核对
-/
def check_b57c8a14ed80_2 : Rule :=
  ⟨none, "本市淇河区域内的规划、建设、保护、利用等活动", .direct, "本条例", false⟩
theorem rule_b57c8a14ed80_2 (e : Evidence) :
    review check_b57c8a14ed80_2 e = expected check_b57c8a14ed80_2 ↔ applies check_b57c8a14ed80_2 e :=
  conclusion_iff check_b57c8a14ed80_2 e
example : tests check_b57c8a14ed80_2 =
    [.apply, .outside, .pending, .notMatched, .pending, .apply, .apply, .apply, .apply, .apply, .apply] := by rfl

/- 《鹤壁市辛村遗址保护条例》
https://flk.npc.gov.cn/detail?id=ff808181857bbb760185816823860b19
原文节选
第二条（节选）　本条例适用于辛村遗址的保护、管理、研究、利用等相关活动。
直接适用与事项核对
-/
def check_1caf5587da9b_2 : Rule :=
  ⟨none, "辛村遗址的保护、管理、研究、利用等相关活动", .direct, "本条例", false⟩
theorem rule_1caf5587da9b_2 (e : Evidence) :
    review check_1caf5587da9b_2 e = expected check_1caf5587da9b_2 ↔ applies check_1caf5587da9b_2 e :=
  conclusion_iff check_1caf5587da9b_2 e
example : tests check_1caf5587da9b_2 =
    [.apply, .outside, .pending, .notMatched, .pending, .apply, .apply, .apply, .apply, .apply, .apply] := by rfl

end LocalLaw.Supplement
