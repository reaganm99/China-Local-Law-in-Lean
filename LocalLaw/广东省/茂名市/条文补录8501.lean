import LocalLaw.ApplicationRoutes

/- 仅核对该分句指定的适用方式。先核实主体、事项、完整地域、版本、其他前提及例外。
“有关规定”等限定须另核所涉部分。可选择参照时，未采用不等于违反义务。
未命中本分句不能推出整部法规不适用。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.ApplicationRoutes

/- 《茂名市制定地方性法规条例》
https://flk.npc.gov.cn/detail?id=ff80818191d6169401921c8703413587
原文节选
第七十条（节选）　市人民代表大会及其常务委员会作出有关地方性法规问题的决定，适用本条例的有关规定。
直接适用与事项核对
-/
def check_ef6133525b40_70 : Rule :=
  ⟨none, "市人民代表大会及其常务委员会作出有关地方性法规问题的决定", .direct, "本条例的有关规定", true⟩
theorem rule_ef6133525b40_70 (e : Evidence) :
    review check_ef6133525b40_70 e = expected check_ef6133525b40_70 ↔ applies check_ef6133525b40_70 e :=
  conclusion_iff check_ef6133525b40_70 e
example : tests check_ef6133525b40_70 =
    [.apply, .outside, .pending, .notMatched, .pending, .apply, .apply, .notMatched, .pending, .apply, .apply] := by rfl

/- 《茂名市气象灾害防御条例》
https://flk.npc.gov.cn/detail?id=ff8081819b697249019bda59f7946ef8
原文节选
第二条（节选）　本条例适用于本市行政区域和管辖海域内的气象灾害防御活动。
直接适用与事项核对
-/
def check_ed55f0012df8_2 : Rule :=
  ⟨none, "本市行政区域和管辖海域内的气象灾害防御活动", .direct, "本条例", false⟩
theorem rule_ed55f0012df8_2 (e : Evidence) :
    review check_ed55f0012df8_2 e = expected check_ed55f0012df8_2 ↔ applies check_ed55f0012df8_2 e :=
  conclusion_iff check_ed55f0012df8_2 e
example : tests check_ed55f0012df8_2 =
    [.apply, .outside, .pending, .notMatched, .pending, .apply, .apply, .apply, .apply, .apply, .apply] := by rfl

/- 《茂名市畜禽养殖污染防治条例》
https://flk.npc.gov.cn/detail?id=ff808181a1cf000801a20b96452f1ba2
原文节选
第四十五条（节选）　短期饲养从外地调入的畜禽的，参照本条例执行。
参照执行与事项核对
-/
def check_4f70fd66c3ac_45 : Rule :=
  ⟨none, "短期饲养从外地调入的畜禽的", .byReference, "本条例执行", false⟩
theorem rule_4f70fd66c3ac_45 (e : Evidence) :
    review check_4f70fd66c3ac_45 e = expected check_4f70fd66c3ac_45 ↔ applies check_4f70fd66c3ac_45 e :=
  conclusion_iff check_4f70fd66c3ac_45 e
example : tests check_4f70fd66c3ac_45 =
    [.refer, .outside, .pending, .notMatched, .pending, .refer, .refer, .refer, .refer, .refer, .refer] := by rfl

/- 《茂名市高州水库水质保护条例》
https://flk.npc.gov.cn/detail?id=ff808181a1cf000801a20b8e5a151b28
原文节选
第二条（节选）　高州水库水质的保护和管理活动适用本条例。
直接适用与事项核对
-/
def check_a7ad57ee3bcb_2 : Rule :=
  ⟨none, "高州水库水质的保护和管理活动", .direct, "本条例", false⟩
theorem rule_a7ad57ee3bcb_2 (e : Evidence) :
    review check_a7ad57ee3bcb_2 e = expected check_a7ad57ee3bcb_2 ↔ applies check_a7ad57ee3bcb_2 e :=
  conclusion_iff check_a7ad57ee3bcb_2 e
example : tests check_a7ad57ee3bcb_2 =
    [.apply, .outside, .pending, .notMatched, .pending, .apply, .apply, .apply, .apply, .apply, .apply] := by rfl

end LocalLaw.Supplement
