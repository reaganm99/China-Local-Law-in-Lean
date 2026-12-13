import LocalLaw.ApplicationRoutes

/- 仅核对该分句指定的适用方式。先核实主体、事项、完整地域、版本、其他前提及例外。
“有关规定”等限定须另核所涉部分。可选择参照时，未采用不等于违反义务。
未命中本分句不能推出整部法规不适用。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.ApplicationRoutes

/- 《东莞市制定地方性法规条例》
https://flk.npc.gov.cn/detail?id=ff8081819014ec3f01905cbf99bd4bdb
原文节选
第七十八条（节选）　市人民代表大会及其常务委员会作出有关地方性法规问题的决定，适用本条例的有关规定。
直接适用与事项核对
-/
def check_77da23ff9927_78 : Rule :=
  ⟨none, "市人民代表大会及其常务委员会作出有关地方性法规问题的决定", .direct, "本条例的有关规定", true⟩
theorem rule_77da23ff9927_78 (e : Evidence) :
    review check_77da23ff9927_78 e = expected check_77da23ff9927_78 ↔ applies check_77da23ff9927_78 e :=
  conclusion_iff check_77da23ff9927_78 e
example : tests check_77da23ff9927_78 =
    [.apply, .outside, .pending, .notMatched, .pending, .apply, .apply, .notMatched, .pending, .apply, .apply] := by rfl

/- 《东莞市气象灾害防御条例》
https://flk.npc.gov.cn/detail?id=ff80818181951e170181a4eaf7254520
原文节选
第二条（节选）　本条例适用于本市行政区域和管辖海域内的气象灾害防御活动。
直接适用与事项核对
-/
def check_5b537ffb3585_2 : Rule :=
  ⟨none, "本市行政区域和管辖海域内的气象灾害防御活动", .direct, "本条例", false⟩
theorem rule_5b537ffb3585_2 (e : Evidence) :
    review check_5b537ffb3585_2 e = expected check_5b537ffb3585_2 ↔ applies check_5b537ffb3585_2 e :=
  conclusion_iff check_5b537ffb3585_2 e
example : tests check_5b537ffb3585_2 =
    [.apply, .outside, .pending, .notMatched, .pending, .apply, .apply, .apply, .apply, .apply, .apply] := by rfl

/- 《东莞市物业管理条例》
https://flk.npc.gov.cn/detail?id=ff8081818f19d70e018f4d117efe07ca
原文节选
第六十七条（节选）　非住宅小区物业管理参照本条例执行。
参照执行与事项核对
-/
def check_0c0536d35958_67 : Rule :=
  ⟨none, "非住宅小区物业管理", .byReference, "本条例执行", false⟩
theorem rule_0c0536d35958_67 (e : Evidence) :
    review check_0c0536d35958_67 e = expected check_0c0536d35958_67 ↔ applies check_0c0536d35958_67 e :=
  conclusion_iff check_0c0536d35958_67 e
example : tests check_0c0536d35958_67 =
    [.refer, .outside, .pending, .notMatched, .pending, .refer, .refer, .refer, .refer, .refer, .refer] := by rfl

end LocalLaw.Supplement
