import LocalLaw.ApplicationRoutes

/- 仅核对该分句指定的适用方式。先核实主体、事项、完整地域、版本、其他前提及例外。
“有关规定”等限定须另核所涉部分。可选择参照时，未采用不等于违反义务。
未命中本分句不能推出整部法规不适用。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.ApplicationRoutes

/- 《定西市元明汪氏家族墓地保护条例》
https://flk.npc.gov.cn/detail?id=ff8081817cdd4739017cde24d99e0948
原文节选
第三条（节选）　本条例适用于开展汪氏家族墓地保护、管理和利用等活动的单位和个人。
直接适用与事项核对
-/
def check_cc4364dfccc8_3 : Rule :=
  ⟨none, "开展汪氏家族墓地保护、管理和利用等活动的单位和个人", .direct, "本条例", false⟩
theorem rule_cc4364dfccc8_3 (e : Evidence) :
    review check_cc4364dfccc8_3 e = expected check_cc4364dfccc8_3 ↔ applies check_cc4364dfccc8_3 e :=
  conclusion_iff check_cc4364dfccc8_3 e
example : tests check_cc4364dfccc8_3 =
    [.apply, .outside, .pending, .notMatched, .pending, .apply, .apply, .apply, .apply, .apply, .apply] := by rfl

/- 《定西市马家窑辛店寺洼遗址保护条例》
https://flk.npc.gov.cn/detail?id=ff8081818a1cb546018a6854da724442
原文节选
第二条（节选）　马家窑遗址、辛店遗址和寺洼遗址的保护、管理和利用等活动，适用本条例。
直接适用与事项核对
-/
def check_d193f1f3c781_2 : Rule :=
  ⟨none, "马家窑遗址、辛店遗址和寺洼遗址的保护、管理和利用等活动", .direct, "本条例", false⟩
theorem rule_d193f1f3c781_2 (e : Evidence) :
    review check_d193f1f3c781_2 e = expected check_d193f1f3c781_2 ↔ applies check_d193f1f3c781_2 e :=
  conclusion_iff check_d193f1f3c781_2 e
example : tests check_d193f1f3c781_2 =
    [.apply, .outside, .pending, .notMatched, .pending, .apply, .apply, .apply, .apply, .apply, .apply] := by rfl

end LocalLaw.Supplement
