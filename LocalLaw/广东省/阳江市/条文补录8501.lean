import LocalLaw.ApplicationRoutes

/- 仅核对该分句指定的适用方式。先核实主体、事项、完整地域、版本、其他前提及例外。
“有关规定”等限定须另核所涉部分。可选择参照时，未采用不等于违反义务。
未命中本分句不能推出整部法规不适用。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.ApplicationRoutes

/- 《阳江市农村生活垃圾管理条例》
https://flk.npc.gov.cn/detail?id=ff80818182ee363f0182f2bd3a1f0e1d
原文节选
第二条（节选）　本条例适用于本市实行城市化管理区域以外的农村生活垃圾的源头减量、清扫、投放、收集、运输、处置及其监督管理活动。
直接适用与事项核对
-/
def check_aa080c3b1eb4_2 : Rule :=
  ⟨none, "本市实行城市化管理区域以外的农村生活垃圾的源头减量、清扫、投放、收集、运输、处置及其监督管理活动", .direct, "本条例", false⟩
theorem rule_aa080c3b1eb4_2 (e : Evidence) :
    review check_aa080c3b1eb4_2 e = expected check_aa080c3b1eb4_2 ↔ applies check_aa080c3b1eb4_2 e :=
  conclusion_iff check_aa080c3b1eb4_2 e
example : tests check_aa080c3b1eb4_2 =
    [.apply, .outside, .pending, .notMatched, .pending, .apply, .apply, .apply, .apply, .apply, .apply] := by rfl

/- 《阳江市制定地方性法规条例》
https://flk.npc.gov.cn/detail?id=ff808181927f0e7b019444e7700f61fd
原文节选
第七十三条（节选）　市人民代表大会及其常务委员会作出有关地方性法规问题的决定，适用本条例的有关规定。
直接适用与事项核对
-/
def check_39c4f781ddd1_73 : Rule :=
  ⟨none, "市人民代表大会及其常务委员会作出有关地方性法规问题的决定", .direct, "本条例的有关规定", true⟩
theorem rule_39c4f781ddd1_73 (e : Evidence) :
    review check_39c4f781ddd1_73 e = expected check_39c4f781ddd1_73 ↔ applies check_39c4f781ddd1_73 e :=
  conclusion_iff check_39c4f781ddd1_73 e
example : tests check_39c4f781ddd1_73 =
    [.apply, .outside, .pending, .notMatched, .pending, .apply, .apply, .notMatched, .pending, .apply, .apply] := by rfl

/- 《阳江市城市生活垃圾分类管理条例》
https://flk.npc.gov.cn/detail?id=ff808181971b83ab0197ab5466a561e3
原文节选
第二条（节选）　本条例适用于本市实行城市化管理区域内生活垃圾的源头减量、分类投放、分类收集、分类运输、分类处理及其监督管理等活动。
直接适用与事项核对
-/
def check_adb7afb56c52_2 : Rule :=
  ⟨none, "本市实行城市化管理区域内生活垃圾的源头减量、分类投放、分类收集、分类运输、分类处理及其监督管理等活动", .direct, "本条例", false⟩
theorem rule_adb7afb56c52_2 (e : Evidence) :
    review check_adb7afb56c52_2 e = expected check_adb7afb56c52_2 ↔ applies check_adb7afb56c52_2 e :=
  conclusion_iff check_adb7afb56c52_2 e
example : tests check_adb7afb56c52_2 =
    [.apply, .outside, .pending, .notMatched, .pending, .apply, .apply, .apply, .apply, .apply, .apply] := by rfl

/- 《阳江市石望铸钱遗址保护条例》
https://flk.npc.gov.cn/detail?id=ff8081818ba41cb4018bb72908aa1763
原文节选
第二条（节选）　本条例适用于石望铸钱遗址的保护、管理和利用等活动。
直接适用与事项核对
-/
def check_e518e128b07e_2 : Rule :=
  ⟨none, "石望铸钱遗址的保护、管理和利用等活动", .direct, "本条例", false⟩
theorem rule_e518e128b07e_2 (e : Evidence) :
    review check_e518e128b07e_2 e = expected check_e518e128b07e_2 ↔ applies check_e518e128b07e_2 e :=
  conclusion_iff check_e518e128b07e_2 e
example : tests check_e518e128b07e_2 =
    [.apply, .outside, .pending, .notMatched, .pending, .apply, .apply, .apply, .apply, .apply, .apply] := by rfl

end LocalLaw.Supplement
