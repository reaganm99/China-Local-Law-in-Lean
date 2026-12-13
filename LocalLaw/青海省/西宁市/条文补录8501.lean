import LocalLaw.ApplicationRoutes

/- 仅核对该分句指定的适用方式。先核实主体、事项、完整地域、版本、其他前提及例外。
“有关规定”等限定须另核所涉部分。可选择参照时，未采用不等于违反义务。
未命中本分句不能推出整部法规不适用。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.ApplicationRoutes

/- 《西宁市城市园林绿化条例》
https://flk.npc.gov.cn/detail?id=ff808081752b7d430175ab07ea0f6f61
原文节选
第二条（节选）　本条例适用于本市城市规划区、镇规划区内城市园林绿地的规划、建设、保护和管理。
直接适用与事项核对
-/
def check_1afd785b7837_2 : Rule :=
  ⟨none, "本市城市规划区、镇规划区内城市园林绿地的规划、建设、保护和管理", .direct, "本条例", false⟩
theorem rule_1afd785b7837_2 (e : Evidence) :
    review check_1afd785b7837_2 e = expected check_1afd785b7837_2 ↔ applies check_1afd785b7837_2 e :=
  conclusion_iff check_1afd785b7837_2 e
example : tests check_1afd785b7837_2 =
    [.apply, .outside, .pending, .notMatched, .pending, .apply, .apply, .apply, .apply, .apply, .apply] := by rfl

/- 《西宁市市容环境卫生管理条例》
https://flk.npc.gov.cn/detail?id=ff80818179c0e42e0179cba99dde12fa
原文节选
第二条（节选）　本条例适用于本市市区（含经济技术开发区所属园区）及所辖县人民政府城镇规划区。
直接适用与事项核对
-/
def check_c1b654bc03ab_2 : Rule :=
  ⟨none, "本市市区（含经济技术开发区所属园区）及所辖县人民政府城镇规划区", .direct, "本条例", false⟩
theorem rule_c1b654bc03ab_2 (e : Evidence) :
    review check_c1b654bc03ab_2 e = expected check_c1b654bc03ab_2 ↔ applies check_c1b654bc03ab_2 e :=
  conclusion_iff check_c1b654bc03ab_2 e
example : tests check_c1b654bc03ab_2 =
    [.apply, .outside, .pending, .notMatched, .pending, .apply, .apply, .apply, .apply, .apply, .apply] := by rfl

/- 《西宁市技术市场条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161280355354505
原文节选
第二条（节选）　本条例适用于自然人、法人和其他组织在本市行政区域内从事技术开发、技术转让、技术咨询、技术服务等技术交易活动以及其他与技术市场相关的活动。
直接适用与事项核对
-/
def check_c66e1fa99fdb_2 : Rule :=
  ⟨none, "自然人、法人和其他组织在本市行政区域内从事技术开发、技术转让、技术咨询、技术服务等技术交易活动以及其他与技术市场相关的活动", .direct, "本条例", false⟩
theorem rule_c66e1fa99fdb_2 (e : Evidence) :
    review check_c66e1fa99fdb_2 e = expected check_c66e1fa99fdb_2 ↔ applies check_c66e1fa99fdb_2 e :=
  conclusion_iff check_c66e1fa99fdb_2 e
example : tests check_c66e1fa99fdb_2 =
    [.apply, .outside, .pending, .notMatched, .pending, .apply, .apply, .apply, .apply, .apply, .apply] := by rfl

/- 《西宁市服务行业环境保护管理条例》
https://flk.npc.gov.cn/detail?id=ff80818179c0e42e0179d0a92aa720c4
原文节选
第二十四条（节选）　市辖县可以参照本条例执行。
可选参照与事项核对
-/
def check_61f8618d7f65_24 : Rule :=
  ⟨none, "市辖县", .optional, "本条例执行", false⟩
theorem rule_61f8618d7f65_24 (e : Evidence) :
    review check_61f8618d7f65_24 e = expected check_61f8618d7f65_24 ↔ applies check_61f8618d7f65_24 e :=
  conclusion_iff check_61f8618d7f65_24 e
example : tests check_61f8618d7f65_24 =
    [.refer, .outside, .pending, .notMatched, .pending, .refer, .refer, .refer, .refer, .unused, .pending] := by rfl

/- 《西宁市餐厨垃圾管理条例》
https://flk.npc.gov.cn/detail?id=ff80818179f5d52f0179fa57500e0750
原文节选
第三条（节选）　本市市区范围内餐厨垃圾的产生、收集、运输、处置及其相关的管理活动适用本条例。
直接适用与事项核对
-/
def check_d4c7f8dc6bba_3 : Rule :=
  ⟨some "本市市区范围内", "餐厨垃圾的产生、收集、运输、处置及其相关的管理活动", .direct, "本条例", false⟩
theorem rule_d4c7f8dc6bba_3 (e : Evidence) :
    review check_d4c7f8dc6bba_3 e = expected check_d4c7f8dc6bba_3 ↔ applies check_d4c7f8dc6bba_3 e :=
  conclusion_iff check_d4c7f8dc6bba_3 e
example : tests check_d4c7f8dc6bba_3 =
    [.apply, .outside, .pending, .notMatched, .pending, .notMatched, .pending, .apply, .apply, .apply, .apply] := by rfl

/- 《西宁市餐厨垃圾管理条例》
https://flk.npc.gov.cn/detail?id=ff80818179f5d52f0179fa57500e0750
原文节选
第四十一条（节选）　本市市辖县可参照本条例执行。
可选参照与事项核对
-/
def check_d4c7f8dc6bba_41 : Rule :=
  ⟨none, "本市市辖县", .optional, "本条例执行", false⟩
theorem rule_d4c7f8dc6bba_41 (e : Evidence) :
    review check_d4c7f8dc6bba_41 e = expected check_d4c7f8dc6bba_41 ↔ applies check_d4c7f8dc6bba_41 e :=
  conclusion_iff check_d4c7f8dc6bba_41 e
example : tests check_d4c7f8dc6bba_41 =
    [.refer, .outside, .pending, .notMatched, .pending, .refer, .refer, .refer, .refer, .unused, .pending] := by rfl

end LocalLaw.Supplement
