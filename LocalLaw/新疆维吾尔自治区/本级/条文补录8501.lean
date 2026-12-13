import LocalLaw.ApplicationRoutes

/- 仅核对该分句指定的适用方式。先核实主体、事项、完整地域、版本、其他前提及例外。
“有关规定”等限定须另核所涉部分。可选择参照时，未采用不等于违反义务。
未命中本分句不能推出整部法规不适用。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.ApplicationRoutes

/- 《新疆维吾尔自治区人民代表大会及其常务委员会立法条例》
https://flk.npc.gov.cn/detail?id=ff8081819e48b493019eb51618dd5f28
原文节选
第七十七条（节选）　自治区人民代表大会及其常务委员会作出有关地方性法规问题的决定，适用本条例的有关规定。
直接适用与事项核对
-/
def check_a43a4efdddf9_77 : Rule :=
  ⟨none, "自治区人民代表大会及其常务委员会作出有关地方性法规问题的决定", .direct, "本条例的有关规定", true⟩
theorem rule_a43a4efdddf9_77 (e : Evidence) :
    review check_a43a4efdddf9_77 e = expected check_a43a4efdddf9_77 ↔ applies check_a43a4efdddf9_77 e :=
  conclusion_iff check_a43a4efdddf9_77 e
example : tests check_a43a4efdddf9_77 =
    [.apply, .outside, .pending, .notMatched, .pending, .apply, .apply, .notMatched, .pending, .apply, .apply] := by rfl

/- 《霍尔果斯经济开发区条例》
https://flk.npc.gov.cn/detail?id=ff8080816eea6bee016f0e4f7d7965dc
原文节选
第二条（节选）　开发区的开发、建设、管理及相关活动，适用本条例。
直接适用与事项核对
-/
def check_8dbf4e1cf7ea_2 : Rule :=
  ⟨none, "开发区的开发、建设、管理及相关活动", .direct, "本条例", false⟩
theorem rule_8dbf4e1cf7ea_2 (e : Evidence) :
    review check_8dbf4e1cf7ea_2 e = expected check_8dbf4e1cf7ea_2 ↔ applies check_8dbf4e1cf7ea_2 e :=
  conclusion_iff check_8dbf4e1cf7ea_2 e
example : tests check_8dbf4e1cf7ea_2 =
    [.apply, .outside, .pending, .notMatched, .pending, .apply, .apply, .apply, .apply, .apply, .apply] := by rfl

end LocalLaw.Supplement
