import LocalLaw.ApplicationRoutes

/- 仅核对该分句指定的适用方式。先核实主体、事项、完整地域、版本、其他前提及例外。
“有关规定”等限定须另核所涉部分。可选择参照时，未采用不等于违反义务。
未命中本分句不能推出整部法规不适用。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.ApplicationRoutes

/- 《海南藏族自治州人民代表大会及其常务委员会立法条例》
https://flk.npc.gov.cn/detail?id=ff808181907350630190e9b849ce1fe9
原文节选
第五十八条（节选）　州人民代表大会及其常务委员会作出有关自治条例、单行条例、地方性法规问题的决定，适用本条例的有关规定。
直接适用与事项核对
-/
def check_ce90999cf0a1_58 : Rule :=
  ⟨none, "州人民代表大会及其常务委员会作出有关自治条例、单行条例、地方性法规问题的决定", .direct, "本条例的有关规定", true⟩
theorem rule_ce90999cf0a1_58 (e : Evidence) :
    review check_ce90999cf0a1_58 e = expected check_ce90999cf0a1_58 ↔ applies check_ce90999cf0a1_58 e :=
  conclusion_iff check_ce90999cf0a1_58 e
example : tests check_ce90999cf0a1_58 =
    [.apply, .outside, .pending, .notMatched, .pending, .apply, .apply, .notMatched, .pending, .apply, .apply] := by rfl

/- 《海南藏族自治州快递市场管理条例》
https://flk.npc.gov.cn/detail?id=ff808181a144173201a18bd5286c16ea
原文节选
第二条（节选）　外卖配送等点对点直接送达物品的活动，不适用本条例。
排除适用与事项核对
-/
def check_8bb3989fbee3_2 : Rule :=
  ⟨none, "外卖配送等点对点直接送达物品的活动", .exclude, "本条例", false⟩
theorem rule_8bb3989fbee3_2 (e : Evidence) :
    review check_8bb3989fbee3_2 e = expected check_8bb3989fbee3_2 ↔ applies check_8bb3989fbee3_2 e :=
  conclusion_iff check_8bb3989fbee3_2 e
example : tests check_8bb3989fbee3_2 =
    [.excluded, .outside, .pending, .notMatched, .pending, .excluded, .excluded, .excluded, .excluded, .excluded, .excluded] := by rfl

end LocalLaw.Supplement
