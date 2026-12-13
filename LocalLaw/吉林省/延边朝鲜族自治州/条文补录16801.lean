import LocalLaw.ApplicationRoutes

/- 仅核对该分句指定的适用方式。先核实主体、事项、完整地域、版本、其他前提及例外。
“有关规定”等限定须另核所涉部分。可选择参照时，未采用不等于违反义务。
未命中本分句不能推出整部法规不适用。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.ApplicationRoutes

/- 《延边朝鲜族自治州养犬管理条例》
https://flk.npc.gov.cn/detail?id=ff808081773f35b501773f4cdd680054
原文节选
第二条（节选）　市人民政府所在地城市建成区和县人民政府所在地镇建成区内养犬及养犬管理活动，适用本条例。
独立分句的直接适用与事项核对
-/
def check_bac08cd5f46c_2 : Rule :=
  ⟨none, "市人民政府所在地城市建成区和县人民政府所在地镇建成区内养犬及养犬管理活动", .direct, "本条例", false⟩
theorem rule_bac08cd5f46c_2 (e : Evidence) :
    review check_bac08cd5f46c_2 e = expected check_bac08cd5f46c_2 ↔ applies check_bac08cd5f46c_2 e :=
  conclusion_iff check_bac08cd5f46c_2 e
example : tests check_bac08cd5f46c_2 =
    [.apply, .outside, .pending, .notMatched, .pending, .apply, .apply, .apply, .apply, .apply, .apply] := by rfl

/- 《延边朝鲜族自治州立法规定》
https://flk.npc.gov.cn/detail?id=ff80818190734f1d0190c90166c31267
原文节选
第二条（节选）　延边朝鲜族自治州人民代表大会（以下简称代表大会）和延边朝鲜族自治州人民代表大会常务委员会（以下简称常务委员会）制定、修改和废止法规，适用本规定。
独立分句的直接适用与事项核对
-/
def check_820c4fada633_2 : Rule :=
  ⟨none, "延边朝鲜族自治州人民代表大会（以下简称代表大会）和延边朝鲜族自治州人民代表大会常务委员会（以下简称常务委员会）制定、修改和废止法规", .direct, "本规定", false⟩
theorem rule_820c4fada633_2 (e : Evidence) :
    review check_820c4fada633_2 e = expected check_820c4fada633_2 ↔ applies check_820c4fada633_2 e :=
  conclusion_iff check_820c4fada633_2 e
example : tests check_820c4fada633_2 =
    [.apply, .outside, .pending, .notMatched, .pending, .apply, .apply, .apply, .apply, .apply, .apply] := by rfl

end LocalLaw.Supplement
