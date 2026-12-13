import LocalLaw.ApplicationRoutes

/- 仅核对该分句指定的适用方式。先核实主体、事项、完整地域、版本、其他前提及例外。
“有关规定”等限定须另核所涉部分。可选择参照时，未采用不等于违反义务。
未命中本分句不能推出整部法规不适用。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.ApplicationRoutes

/- 《张家界市人民代表大会及其常务委员会制定地方性法规条例》
https://flk.npc.gov.cn/detail?id=ff80808175265dd40176a767f4e22589
原文节选
第四十七条（节选）　地方性法规的修改、废止程序，适用本条例的有关规定。
直接适用与事项核对
-/
def check_97552dd6ac9a_47 : Rule :=
  ⟨none, "地方性法规的修改、废止程序", .direct, "本条例的有关规定", true⟩
theorem rule_97552dd6ac9a_47 (e : Evidence) :
    review check_97552dd6ac9a_47 e = expected check_97552dd6ac9a_47 ↔ applies check_97552dd6ac9a_47 e :=
  conclusion_iff check_97552dd6ac9a_47 e
example : tests check_97552dd6ac9a_47 =
    [.apply, .outside, .pending, .notMatched, .pending, .apply, .apply, .notMatched, .pending, .apply, .apply] := by rfl

/- 《张家界市农村村民住房规划建设管理规定》
https://flk.npc.gov.cn/detail?id=ff808081752b7d4301766a3b19ee7ce8
原文节选
第二条（节选）　本市行政区域内，城镇开发边界以外，集体所有土地上农村村民新建、重建、改建、扩建住房的规划建设等活动，适用本规定。
直接适用与事项核对
-/
def check_0116f0dbdeb8_2 : Rule :=
  ⟨some "本市行政区域内", "，城镇开发边界以外，集体所有土地上农村村民新建、重建、改建、扩建住房的规划建设等活动", .direct, "本规定", false⟩
theorem rule_0116f0dbdeb8_2 (e : Evidence) :
    review check_0116f0dbdeb8_2 e = expected check_0116f0dbdeb8_2 ↔ applies check_0116f0dbdeb8_2 e :=
  conclusion_iff check_0116f0dbdeb8_2 e
example : tests check_0116f0dbdeb8_2 =
    [.apply, .outside, .pending, .notMatched, .pending, .notMatched, .pending, .apply, .apply, .apply, .apply] := by rfl

/- 《张家界市农村村民住房规划建设管理规定》
https://flk.npc.gov.cn/detail?id=ff808081752b7d4301766a3b19ee7ce8
原文节选
第二十二条（节选）　街道办事处等管理机构辖区范围内的农村村民住房的规划建设管理，参照本规定执行。
参照执行与事项核对
-/
def check_0116f0dbdeb8_22 : Rule :=
  ⟨none, "街道办事处等管理机构辖区范围内的农村村民住房的规划建设管理", .byReference, "本规定执行", false⟩
theorem rule_0116f0dbdeb8_22 (e : Evidence) :
    review check_0116f0dbdeb8_22 e = expected check_0116f0dbdeb8_22 ↔ applies check_0116f0dbdeb8_22 e :=
  conclusion_iff check_0116f0dbdeb8_22 e
example : tests check_0116f0dbdeb8_22 =
    [.refer, .outside, .pending, .notMatched, .pending, .refer, .refer, .refer, .refer, .refer, .refer] := by rfl

/- 《张家界市城镇绿化条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161281b52065c70
原文节选
第二条（节选）　本条例适用于本市城市、镇规划区建设用地范围内以及市、区县人民政府确定的用于城镇绿化区域内的绿化规划、建设、保护和管理。
直接适用与事项核对
-/
def check_2a96f01a021d_2 : Rule :=
  ⟨none, "本市城市、镇规划区建设用地范围内以及市、区县人民政府确定的用于城镇绿化区域内的绿化规划、建设、保护和管理", .direct, "本条例", false⟩
theorem rule_2a96f01a021d_2 (e : Evidence) :
    review check_2a96f01a021d_2 e = expected check_2a96f01a021d_2 ↔ applies check_2a96f01a021d_2 e :=
  conclusion_iff check_2a96f01a021d_2 e
example : tests check_2a96f01a021d_2 =
    [.apply, .outside, .pending, .notMatched, .pending, .apply, .apply, .apply, .apply, .apply, .apply] := by rfl

/- 《张家界市城镇绿化条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161281b52065c70
原文节选
第二十四条（节选）　乡、民族乡规划区建设用地范围内绿化的规划、建设、保护和管理参照本条例执行。
参照执行与事项核对
-/
def check_2a96f01a021d_24 : Rule :=
  ⟨none, "乡、民族乡规划区建设用地范围内绿化的规划、建设、保护和管理", .byReference, "本条例执行", false⟩
theorem rule_2a96f01a021d_24 (e : Evidence) :
    review check_2a96f01a021d_24 e = expected check_2a96f01a021d_24 ↔ applies check_2a96f01a021d_24 e :=
  conclusion_iff check_2a96f01a021d_24 e
example : tests check_2a96f01a021d_24 =
    [.refer, .outside, .pending, .notMatched, .pending, .refer, .refer, .refer, .refer, .refer, .refer] := by rfl

/- 《张家界市溶洞天坑污染防治规定》
https://flk.npc.gov.cn/detail?id=ff808181a1cf04ce01a1ed8e41ed7a67
原文节选
第一条（节选）　本行政区域内溶洞天坑的污染防治与生态环境保护，适用本规定。
直接适用与事项核对
-/
def check_a98499dcb083_1 : Rule :=
  ⟨none, "本行政区域内溶洞天坑的污染防治与生态环境保护", .direct, "本规定", false⟩
theorem rule_a98499dcb083_1 (e : Evidence) :
    review check_a98499dcb083_1 e = expected check_a98499dcb083_1 ↔ applies check_a98499dcb083_1 e :=
  conclusion_iff check_a98499dcb083_1 e
example : tests check_a98499dcb083_1 =
    [.apply, .outside, .pending, .notMatched, .pending, .apply, .apply, .apply, .apply, .apply, .apply] := by rfl

end LocalLaw.Supplement
