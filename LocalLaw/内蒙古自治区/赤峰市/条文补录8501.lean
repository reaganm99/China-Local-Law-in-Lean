import LocalLaw.ApplicationRoutes

/- 仅核对该分句指定的适用方式。先核实主体、事项、完整地域、版本、其他前提及例外。
“有关规定”等限定须另核所涉部分。可选择参照时，未采用不等于违反义务。
未命中本分句不能推出整部法规不适用。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.ApplicationRoutes

/- 《赤峰市农村牧区人居环境治理条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff541ea01a07aafcd0e7725
原文节选
第二条（节选）　本条例适用于本市农村牧区人居环境治理活动。
直接适用与事项核对
-/
def check_8447f03c27c9_2 : Rule :=
  ⟨none, "本市农村牧区人居环境治理活动", .direct, "本条例", false⟩
theorem rule_8447f03c27c9_2 (e : Evidence) :
    review check_8447f03c27c9_2 e = expected check_8447f03c27c9_2 ↔ applies check_8447f03c27c9_2 e :=
  conclusion_iff check_8447f03c27c9_2 e
example : tests check_8447f03c27c9_2 =
    [.apply, .outside, .pending, .notMatched, .pending, .apply, .apply, .apply, .apply, .apply, .apply] := by rfl

/- 《赤峰市红山文化遗址群保护条例》
https://flk.npc.gov.cn/detail?id=ff808181844232f701853f3818c40bdd
原文节选
第二条（节选）　红山文化遗址群的保护、管理和利用等活动，适用本条例。
直接适用与事项核对
-/
def check_5bf3dd6a2f04_2 : Rule :=
  ⟨none, "红山文化遗址群的保护、管理和利用等活动", .direct, "本条例", false⟩
theorem rule_5bf3dd6a2f04_2 (e : Evidence) :
    review check_5bf3dd6a2f04_2 e = expected check_5bf3dd6a2f04_2 ↔ applies check_5bf3dd6a2f04_2 e :=
  conclusion_iff check_5bf3dd6a2f04_2 e
example : tests check_5bf3dd6a2f04_2 =
    [.apply, .outside, .pending, .notMatched, .pending, .apply, .apply, .apply, .apply, .apply, .apply] := by rfl

/- 《赤峰市辽代都城州城帝陵遗址保护条例》
https://flk.npc.gov.cn/detail?id=ff8080816fbc57c10170d2adec267e3b
原文节选
第二条（节选）　本条例适用于辽代都城州城帝陵遗址的保护、管理和利用等活动。
直接适用与事项核对
-/
def check_f4b4f5e90d3d_2 : Rule :=
  ⟨none, "辽代都城州城帝陵遗址的保护、管理和利用等活动", .direct, "本条例", false⟩
theorem rule_f4b4f5e90d3d_2 (e : Evidence) :
    review check_f4b4f5e90d3d_2 e = expected check_f4b4f5e90d3d_2 ↔ applies check_f4b4f5e90d3d_2 e :=
  conclusion_iff check_f4b4f5e90d3d_2 e
example : tests check_f4b4f5e90d3d_2 =
    [.apply, .outside, .pending, .notMatched, .pending, .apply, .apply, .apply, .apply, .apply, .apply] := by rfl

end LocalLaw.Supplement
