import LocalLaw.ApplicationRoutes

/- 仅核对该分句指定的适用方式。先核实主体、事项、完整地域、版本、其他前提及例外。
“有关规定”等限定须另核所涉部分。可选择参照时，未采用不等于违反义务。
未命中本分句不能推出整部法规不适用。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.ApplicationRoutes

/- 《江门市制定地方性法规条例》
https://flk.npc.gov.cn/detail?id=ff808181927f09310193046cd246710d
原文节选
第七十四条（节选）　市人民代表大会及其常务委员会作出有关地方性法规问题的决定，适用本条例的有关规定。
直接适用与事项核对
-/
def check_3fd52927ae36_74 : Rule :=
  ⟨none, "市人民代表大会及其常务委员会作出有关地方性法规问题的决定", .direct, "本条例的有关规定", true⟩
theorem rule_3fd52927ae36_74 (e : Evidence) :
    review check_3fd52927ae36_74 e = expected check_3fd52927ae36_74 ↔ applies check_3fd52927ae36_74 e :=
  conclusion_iff check_3fd52927ae36_74 e
example : tests check_3fd52927ae36_74 =
    [.apply, .outside, .pending, .notMatched, .pending, .apply, .apply, .notMatched, .pending, .apply, .apply] := by rfl

/- 《江门市固体废物污染防治区域协同规定》
https://flk.npc.gov.cn/detail?id=ff8081819b697249019bc4920e5f2fb1
原文节选
第二条（节选）　本规定适用于本市与珠海市、中山市固体废物污染协同防治及有关活动。
直接适用与事项核对
-/
def check_f2f44e37ceb2_2 : Rule :=
  ⟨none, "本市与珠海市、中山市固体废物污染协同防治及有关活动", .direct, "本规定", false⟩
theorem rule_f2f44e37ceb2_2 (e : Evidence) :
    review check_f2f44e37ceb2_2 e = expected check_f2f44e37ceb2_2 ↔ applies check_f2f44e37ceb2_2 e :=
  conclusion_iff check_f2f44e37ceb2_2 e
example : tests check_f2f44e37ceb2_2 =
    [.apply, .outside, .pending, .notMatched, .pending, .apply, .apply, .apply, .apply, .apply, .apply] := by rfl

/- 《江门市气象灾害防御条例》
https://flk.npc.gov.cn/detail?id=ff808181a1cf04ce01a210776fbb089c
原文节选
第二条（节选）　本条例适用于本市行政区域和管辖海域内的气象灾害防御活动。
直接适用与事项核对
-/
def check_253c90111840_2 : Rule :=
  ⟨none, "本市行政区域和管辖海域内的气象灾害防御活动", .direct, "本条例", false⟩
theorem rule_253c90111840_2 (e : Evidence) :
    review check_253c90111840_2 e = expected check_253c90111840_2 ↔ applies check_253c90111840_2 e :=
  conclusion_iff check_253c90111840_2 e
example : tests check_253c90111840_2 =
    [.apply, .outside, .pending, .notMatched, .pending, .apply, .apply, .apply, .apply, .apply, .apply] := by rfl

end LocalLaw.Supplement
