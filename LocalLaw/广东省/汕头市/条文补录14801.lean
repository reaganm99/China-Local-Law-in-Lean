import LocalLaw.ApplicationRoutes

/- 仅核对该分句指定的适用方式。先核实主体、事项、完整地域、版本、其他前提及例外。
“有关规定”等限定须另核所涉部分。可选择参照时，未采用不等于违反义务。
未命中本分句不能推出整部法规不适用。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.ApplicationRoutes

/- 《汕头市人民代表大会常务委员会讨论决定重大事项规定》
https://flk.npc.gov.cn/detail?id=ff808081713927d10171bb78a76e17ca
原文节选
第三条（节选）　市人大常委会讨论、决定本行政区域内经济建设、政治建设、文化建设、社会建设、生态文明建设中具有根本性、全局性、长远性的重大事项，适用本规定。
直接适用与事项核对
-/
def check_a3f05af6d4be_3 : Rule :=
  ⟨none, "市人大常委会讨论、决定本行政区域内经济建设、政治建设、文化建设、社会建设、生态文明建设中具有根本性、全局性、长远性的重大事项", .direct, "本规定", false⟩
theorem rule_a3f05af6d4be_3 (e : Evidence) :
    review check_a3f05af6d4be_3 e = expected check_a3f05af6d4be_3 ↔ applies check_a3f05af6d4be_3 e :=
  conclusion_iff check_a3f05af6d4be_3 e
example : tests check_a3f05af6d4be_3 =
    [.apply, .outside, .pending, .notMatched, .pending, .apply, .apply, .apply, .apply, .apply, .apply] := by rfl

/- 《汕头市防御雷电灾害条例》
https://flk.npc.gov.cn/detail?id=ff80808177e75f880177f76b23590f72
原文节选
第二条（节选）　本条例适用于本市行政区域内的雷电灾害防御活动。
直接适用与事项核对
-/
def check_07793d49dbc8_2 : Rule :=
  ⟨some "本市行政区域内", "的雷电灾害防御活动", .direct, "本条例", false⟩
theorem rule_07793d49dbc8_2 (e : Evidence) :
    review check_07793d49dbc8_2 e = expected check_07793d49dbc8_2 ↔ applies check_07793d49dbc8_2 e :=
  conclusion_iff check_07793d49dbc8_2 e
example : tests check_07793d49dbc8_2 =
    [.apply, .outside, .pending, .notMatched, .pending, .notMatched, .pending, .apply, .apply, .apply, .apply] := by rfl

end LocalLaw.Supplement
