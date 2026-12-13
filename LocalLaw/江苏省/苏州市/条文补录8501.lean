import LocalLaw.ApplicationRoutes

/- 仅核对该分句指定的适用方式。先核实主体、事项、完整地域、版本、其他前提及例外。
“有关规定”等限定须另核所涉部分。可选择参照时，未采用不等于违反义务。
未命中本分句不能推出整部法规不适用。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.ApplicationRoutes

/- 《苏州市人民代表大会代表议案工作条例》
https://flk.npc.gov.cn/detail?id=ff8081819cf9f6cf019db8646f5e77f4
原文节选
第二十六条（节选）　县级市（区）人民代表大会、镇人民代表大会的代表议案工作可以参照本条例执行。
可选参照与事项核对
-/
def check_7041f0cb600a_26 : Rule :=
  ⟨none, "县级市（区）人民代表大会、镇人民代表大会的代表议案工作", .optional, "本条例执行", false⟩
theorem rule_7041f0cb600a_26 (e : Evidence) :
    review check_7041f0cb600a_26 e = expected check_7041f0cb600a_26 ↔ applies check_7041f0cb600a_26 e :=
  conclusion_iff check_7041f0cb600a_26 e
example : tests check_7041f0cb600a_26 =
    [.refer, .outside, .pending, .notMatched, .pending, .refer, .refer, .refer, .refer, .unused, .pending] := by rfl

/- 《苏州市人民代表大会常务委员会关于执法检查的规定》
https://flk.npc.gov.cn/detail?id=4028abcc6127779301612837fe9e7778
原文节选
第二条（节选）　本规定适用于市和县级市、区人民代表大会常务委员会组织的执法检查。
直接适用与事项核对
-/
def check_b3983d5759e7_2 : Rule :=
  ⟨none, "市和县级市、区人民代表大会常务委员会组织的执法检查", .direct, "本规定", false⟩
theorem rule_b3983d5759e7_2 (e : Evidence) :
    review check_b3983d5759e7_2 e = expected check_b3983d5759e7_2 ↔ applies check_b3983d5759e7_2 e :=
  conclusion_iff check_b3983d5759e7_2 e
example : tests check_b3983d5759e7_2 =
    [.apply, .outside, .pending, .notMatched, .pending, .apply, .apply, .apply, .apply, .apply, .apply] := by rfl

/- 《苏州市古城墙保护条例》
https://flk.npc.gov.cn/detail?id=2c90e5ba617a3f5b01618cdc58f30310
原文节选
第二十四条（节选）　苏州历史城区外经考古探明的古城墙的保护、利用和管理，参照本条例执行。
参照执行与事项核对
-/
def check_1c723a84d3c9_24 : Rule :=
  ⟨none, "苏州历史城区外经考古探明的古城墙的保护、利用和管理", .byReference, "本条例执行", false⟩
theorem rule_1c723a84d3c9_24 (e : Evidence) :
    review check_1c723a84d3c9_24 e = expected check_1c723a84d3c9_24 ↔ applies check_1c723a84d3c9_24 e :=
  conclusion_iff check_1c723a84d3c9_24 e
example : tests check_1c723a84d3c9_24 =
    [.refer, .outside, .pending, .notMatched, .pending, .refer, .refer, .refer, .refer, .refer, .refer] := by rfl

/- 《苏州市太湖生态岛条例》
https://flk.npc.gov.cn/detail?id=ff8081817a332fe2017a37c1e73c05e6
原文节选
第二条（节选）　太湖生态岛的规划、保护和发展及其相关活动的管理和监督，适用本条例。
直接适用与事项核对
-/
def check_a43f45a88a07_2 : Rule :=
  ⟨none, "太湖生态岛的规划、保护和发展及其相关活动的管理和监督", .direct, "本条例", false⟩
theorem rule_a43f45a88a07_2 (e : Evidence) :
    review check_a43f45a88a07_2 e = expected check_a43f45a88a07_2 ↔ applies check_a43f45a88a07_2 e :=
  conclusion_iff check_a43f45a88a07_2 e
example : tests check_a43f45a88a07_2 =
    [.apply, .outside, .pending, .notMatched, .pending, .apply, .apply, .apply, .apply, .apply, .apply] := by rfl

/- 《苏州市市政设施管理条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161283def357d6d
原文节选
第五十五条（节选）　本市行政区域内农村道路、桥涵、照明、供水、排水、防洪等设施的规划、建设、使用、养护、维修及其监督管理活动，参照本条例执行。
参照执行与事项核对
-/
def check_8cac99031325_55 : Rule :=
  ⟨some "本市行政区域内", "农村道路、桥涵、照明、供水、排水、防洪等设施的规划、建设、使用、养护、维修及其监督管理活动", .byReference, "本条例执行", false⟩
theorem rule_8cac99031325_55 (e : Evidence) :
    review check_8cac99031325_55 e = expected check_8cac99031325_55 ↔ applies check_8cac99031325_55 e :=
  conclusion_iff check_8cac99031325_55 e
example : tests check_8cac99031325_55 =
    [.refer, .outside, .pending, .notMatched, .pending, .notMatched, .pending, .refer, .refer, .refer, .refer] := by rfl

end LocalLaw.Supplement
