import LocalLaw.ApplicationRoutes

/- 仅核对该分句指定的适用方式。先核实主体、事项、完整地域、版本、其他前提及例外。
“有关规定”等限定须另核所涉部分。可选择参照时，未采用不等于违反义务。
未命中本分句不能推出整部法规不适用。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.ApplicationRoutes

/- 《大同市燃煤污染防治条例》
https://flk.npc.gov.cn/detail?id=ff8080816eea6bee016f0e1b10a0658e
原文节选
第二条（节选）　本行政区域内煤炭生产、加工、储运、销售、使用，以及燃煤污染防治活动，适用本条例。
直接适用与事项核对
-/
def check_712ad7bfcee8_2 : Rule :=
  ⟨none, "本行政区域内煤炭生产、加工、储运、销售、使用，以及燃煤污染防治活动", .direct, "本条例", false⟩
theorem rule_712ad7bfcee8_2 (e : Evidence) :
    review check_712ad7bfcee8_2 e = expected check_712ad7bfcee8_2 ↔ applies check_712ad7bfcee8_2 e :=
  conclusion_iff check_712ad7bfcee8_2 e
example : tests check_712ad7bfcee8_2 =
    [.apply, .outside, .pending, .notMatched, .pending, .apply, .apply, .apply, .apply, .apply, .apply] := by rfl

/- 《大同火山群保护条例》
https://flk.npc.gov.cn/detail?id=ff808181791b839c017968b38732595c
原文节选
第二条（节选）　在大同火山群保护范围进行保护管理等活动，适用本条例。
直接适用与事项核对
-/
def check_1fa4be074cf1_2 : Rule :=
  ⟨none, "在大同火山群保护范围进行保护管理等活动", .direct, "本条例", false⟩
theorem rule_1fa4be074cf1_2 (e : Evidence) :
    review check_1fa4be074cf1_2 e = expected check_1fa4be074cf1_2 ↔ applies check_1fa4be074cf1_2 e :=
  conclusion_iff check_1fa4be074cf1_2 e
example : tests check_1fa4be074cf1_2 =
    [.apply, .outside, .pending, .notMatched, .pending, .apply, .apply, .apply, .apply, .apply, .apply] := by rfl

/- 《恒山风景名胜区保护条例》
https://flk.npc.gov.cn/detail?id=ff808081713927d101716358eaae34ee
原文节选
第三条（节选）　恒山风景名胜区的规划、建设、保护、利用和管理，适用本条例。
直接适用与事项核对
-/
def check_3c85cd6c83a1_3 : Rule :=
  ⟨none, "恒山风景名胜区的规划、建设、保护、利用和管理", .direct, "本条例", false⟩
theorem rule_3c85cd6c83a1_3 (e : Evidence) :
    review check_3c85cd6c83a1_3 e = expected check_3c85cd6c83a1_3 ↔ applies check_3c85cd6c83a1_3 e :=
  conclusion_iff check_3c85cd6c83a1_3 e
example : tests check_3c85cd6c83a1_3 =
    [.apply, .outside, .pending, .notMatched, .pending, .apply, .apply, .apply, .apply, .apply, .apply] := by rfl

end LocalLaw.Supplement
