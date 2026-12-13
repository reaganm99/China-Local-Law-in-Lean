import LocalLaw.ApplicationRoutes

/- 仅核对该分句指定的适用方式。先核实主体、事项、完整地域、版本、其他前提及例外。
“有关规定”等限定须另核所涉部分。可选择参照时，未采用不等于违反义务。
未命中本分句不能推出整部法规不适用。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.ApplicationRoutes

/- 《乐山大佛世界文化和自然遗产保护条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54ab801a13ea019c2449e
原文节选
第二条（节选）　本条例适用于乐山大佛世界文化和自然遗产的保护和管理。
直接适用与事项核对
-/
def check_97f6520b1cbd_2 : Rule :=
  ⟨none, "乐山大佛世界文化和自然遗产的保护和管理", .direct, "本条例", false⟩
theorem rule_97f6520b1cbd_2 (e : Evidence) :
    review check_97f6520b1cbd_2 e = expected check_97f6520b1cbd_2 ↔ applies check_97f6520b1cbd_2 e :=
  conclusion_iff check_97f6520b1cbd_2 e
example : tests check_97f6520b1cbd_2 =
    [.apply, .outside, .pending, .notMatched, .pending, .apply, .apply, .apply, .apply, .apply, .apply] := by rfl

/- 《乐山市中心城区绿心保护条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54a6401a13e9edda26980
原文节选
第二条（节选）　乐山市中心城区绿心的规划、建设、保护、利用和管理，适用本条例。
直接适用与事项核对
-/
def check_d878293bde03_2 : Rule :=
  ⟨none, "乐山市中心城区绿心的规划、建设、保护、利用和管理", .direct, "本条例", false⟩
theorem rule_d878293bde03_2 (e : Evidence) :
    review check_d878293bde03_2 e = expected check_d878293bde03_2 ↔ applies check_d878293bde03_2 e :=
  conclusion_iff check_d878293bde03_2 e
example : tests check_d878293bde03_2 =
    [.apply, .outside, .pending, .notMatched, .pending, .apply, .apply, .apply, .apply, .apply, .apply] := by rfl

/- 《峨眉山世界文化和自然遗产保护条例》
https://flk.npc.gov.cn/detail?id=ff808181a0bc9b0a01a13ea1fe383d8c
原文节选
第二条（节选）　本条例适用于峨眉山世界文化和自然遗产的保护和管理。
直接适用与事项核对
-/
def check_6ddf28d3f5e0_2 : Rule :=
  ⟨none, "峨眉山世界文化和自然遗产的保护和管理", .direct, "本条例", false⟩
theorem rule_6ddf28d3f5e0_2 (e : Evidence) :
    review check_6ddf28d3f5e0_2 e = expected check_6ddf28d3f5e0_2 ↔ applies check_6ddf28d3f5e0_2 e :=
  conclusion_iff check_6ddf28d3f5e0_2 e
example : tests check_6ddf28d3f5e0_2 =
    [.apply, .outside, .pending, .notMatched, .pending, .apply, .apply, .apply, .apply, .apply, .apply] := by rfl

end LocalLaw.Supplement
