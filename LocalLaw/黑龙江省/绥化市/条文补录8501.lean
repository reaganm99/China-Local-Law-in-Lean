import LocalLaw.ApplicationRoutes

/- 仅核对该分句指定的适用方式。先核实主体、事项、完整地域、版本、其他前提及例外。
“有关规定”等限定须另核所涉部分。可选择参照时，未采用不等于违反义务。
未命中本分句不能推出整部法规不适用。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.ApplicationRoutes

/- 《绥化市人民代表大会及其常务委员会立法条例》
https://flk.npc.gov.cn/detail?id=ff808181927f0e7b0196a36d45192a79
原文节选
第八十七条（节选）　市人民代表大会及其常务委员会作出有关地方性法规问题的决定或者决议，适用本条例的有关规定。
直接适用与事项核对
-/
def check_6afa2c987780_87 : Rule :=
  ⟨none, "市人民代表大会及其常务委员会作出有关地方性法规问题的决定或者决议", .direct, "本条例的有关规定", true⟩
theorem rule_6afa2c987780_87 (e : Evidence) :
    review check_6afa2c987780_87 e = expected check_6afa2c987780_87 ↔ applies check_6afa2c987780_87 e :=
  conclusion_iff check_6afa2c987780_87 e
example : tests check_6afa2c987780_87 =
    [.apply, .outside, .pending, .notMatched, .pending, .apply, .apply, .notMatched, .pending, .apply, .apply] := by rfl

/- 《绥化市保护松花江新发饮用水水源规定》
https://flk.npc.gov.cn/detail?id=ff808181971b897301979a72e57a56e2
原文节选
第二条（节选）　本规定适用于绥化市下辖肇东市行政区域内松花江新发饮用水水源的保护、监督管理和跨区域保护协作等活动。
直接适用与事项核对
-/
def check_bd0653492104_2 : Rule :=
  ⟨none, "绥化市下辖肇东市行政区域内松花江新发饮用水水源的保护、监督管理和跨区域保护协作等活动", .direct, "本规定", false⟩
theorem rule_bd0653492104_2 (e : Evidence) :
    review check_bd0653492104_2 e = expected check_bd0653492104_2 ↔ applies check_bd0653492104_2 e :=
  conclusion_iff check_bd0653492104_2 e
example : tests check_bd0653492104_2 =
    [.apply, .outside, .pending, .notMatched, .pending, .apply, .apply, .apply, .apply, .apply, .apply] := by rfl

/- 《绥化市城市供水用水管理条例》
https://flk.npc.gov.cn/detail?id=ff8081818c24e05b018d0acd229f39d9
原文节选
第二条（节选）　本条例适用于本市实行城镇化管理的区域供水用水及相关管理活动。
直接适用与事项核对
-/
def check_d8e0969f6ada_2 : Rule :=
  ⟨none, "本市实行城镇化管理的区域供水用水及相关管理活动", .direct, "本条例", false⟩
theorem rule_d8e0969f6ada_2 (e : Evidence) :
    review check_d8e0969f6ada_2 e = expected check_d8e0969f6ada_2 ↔ applies check_d8e0969f6ada_2 e :=
  conclusion_iff check_d8e0969f6ada_2 e
example : tests check_d8e0969f6ada_2 =
    [.apply, .outside, .pending, .notMatched, .pending, .apply, .apply, .apply, .apply, .apply, .apply] := by rfl

end LocalLaw.Supplement
