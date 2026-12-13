import LocalLaw.ApplicationRoutes

/- 仅核对该分句指定的适用方式。先核实主体、事项、完整地域、版本、其他前提及例外。
“有关规定”等限定须另核所涉部分。可选择参照时，未采用不等于违反义务。
未命中本分句不能推出整部法规不适用。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.ApplicationRoutes

/- 《莆田市人民代表大会及其常务委员会立法条例》
https://flk.npc.gov.cn/detail?id=ff808181927f12760196674cea7d07e1
原文节选
第二条（节选）　莆田市人民代表大会及其常务委员会制定、修改、废止和解释地方性法规，常务委员会审查市人民政府报请备案的规章，适用本条例。
独立分句的直接适用与事项核对
-/
def check_2653133ec44d_2 : Rule :=
  ⟨none, "莆田市人民代表大会及其常务委员会制定、修改、废止和解释地方性法规，常务委员会审查市人民政府报请备案的规章", .direct, "本条例", false⟩
theorem rule_2653133ec44d_2 (e : Evidence) :
    review check_2653133ec44d_2 e = expected check_2653133ec44d_2 ↔ applies check_2653133ec44d_2 e :=
  conclusion_iff check_2653133ec44d_2 e
example : tests check_2653133ec44d_2 =
    [.apply, .outside, .pending, .notMatched, .pending, .apply, .apply, .apply, .apply, .apply, .apply] := by rfl

/- 《莆田市湄洲岛保护管理条例》
https://flk.npc.gov.cn/detail?id=2c90e5b96c128b4c016c73d9948907e4
原文节选
第二条（节选）　湄洲岛国家旅游度假区管理委员会（以下简称湄洲岛管委会）管辖区域的规划、建设、保护、管理及相关活动，适用本条例。
独立分句的直接适用与事项核对
-/
def check_684a47b083b5_2 : Rule :=
  ⟨none, "湄洲岛国家旅游度假区管理委员会（以下简称湄洲岛管委会）管辖区域的规划、建设、保护、管理及相关活动", .direct, "本条例", false⟩
theorem rule_684a47b083b5_2 (e : Evidence) :
    review check_684a47b083b5_2 e = expected check_684a47b083b5_2 ↔ applies check_684a47b083b5_2 e :=
  conclusion_iff check_684a47b083b5_2 e
example : tests check_684a47b083b5_2 =
    [.apply, .outside, .pending, .notMatched, .pending, .apply, .apply, .apply, .apply, .apply, .apply] := by rfl

end LocalLaw.Supplement
