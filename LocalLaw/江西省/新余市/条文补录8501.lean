import LocalLaw.ApplicationRoutes

/- 仅核对该分句指定的适用方式。先核实主体、事项、完整地域、版本、其他前提及例外。
“有关规定”等限定须另核所涉部分。可选择参照时，未采用不等于违反义务。
未命中本分句不能推出整部法规不适用。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.ApplicationRoutes

/- 《新余市仙女湖水体保护条例》
https://flk.npc.gov.cn/detail?id=2c90e5bb688822730168dba2cb470d13
原文节选
第二条（节选）　仙女湖水体的保护、治理、利用和监督管理活动适用本条例。
直接适用与事项核对
-/
def check_2b5c4e9dd3b9_2 : Rule :=
  ⟨none, "仙女湖水体的保护、治理、利用和监督管理活动", .direct, "本条例", false⟩
theorem rule_2b5c4e9dd3b9_2 (e : Evidence) :
    review check_2b5c4e9dd3b9_2 e = expected check_2b5c4e9dd3b9_2 ↔ applies check_2b5c4e9dd3b9_2 e :=
  conclusion_iff check_2b5c4e9dd3b9_2 e
example : tests check_2b5c4e9dd3b9_2 =
    [.apply, .outside, .pending, .notMatched, .pending, .apply, .apply, .apply, .apply, .apply, .apply] := by rfl

/- 《新余市养犬管理条例》
https://flk.npc.gov.cn/detail?id=ff80818199e72aa4019a299670091070
原文节选
第三十三条（节选）　高新技术产业开发区管委会、仙女湖风景名胜区管委会和高铁新区管委会辖区内的养犬管理工作，参照本条例执行。
参照执行与事项核对
-/
def check_c14790ea3bc6_33 : Rule :=
  ⟨none, "高新技术产业开发区管委会、仙女湖风景名胜区管委会和高铁新区管委会辖区内的养犬管理工作", .byReference, "本条例执行", false⟩
theorem rule_c14790ea3bc6_33 (e : Evidence) :
    review check_c14790ea3bc6_33 e = expected check_c14790ea3bc6_33 ↔ applies check_c14790ea3bc6_33 e :=
  conclusion_iff check_c14790ea3bc6_33 e
example : tests check_c14790ea3bc6_33 =
    [.refer, .outside, .pending, .notMatched, .pending, .refer, .refer, .refer, .refer, .refer, .refer] := by rfl

/- 《新余市农村房屋建设管理条例》
https://flk.npc.gov.cn/detail?id=ff8081818a1cb709018a2a89cad5414e
原文节选
第二条（节选）　本市行政区域内国土空间规划划定的城镇开发边界以外的农村集体所有土地上的房屋新建、改建、扩建及其监督管理，适用本条例。
直接适用与事项核对
-/
def check_62e80ebdc2cd_2 : Rule :=
  ⟨some "本市行政区域内", "国土空间规划划定的城镇开发边界以外的农村集体所有土地上的房屋新建、改建、扩建及其监督管理", .direct, "本条例", false⟩
theorem rule_62e80ebdc2cd_2 (e : Evidence) :
    review check_62e80ebdc2cd_2 e = expected check_62e80ebdc2cd_2 ↔ applies check_62e80ebdc2cd_2 e :=
  conclusion_iff check_62e80ebdc2cd_2 e
example : tests check_62e80ebdc2cd_2 =
    [.apply, .outside, .pending, .notMatched, .pending, .notMatched, .pending, .apply, .apply, .apply, .apply] := by rfl

/- 《新余市孔目江水体保护条例》
https://flk.npc.gov.cn/detail?id=ff808181927f09310192e15ebac0628d
原文节选
第三十八条（节选）　高新技术产业开发区管委会、仙女湖风景名胜区管委会和高铁新区管委会辖区内的孔目江水体保护工作，参照本条例执行。
参照执行与事项核对
-/
def check_44f06a5d86ea_38 : Rule :=
  ⟨none, "高新技术产业开发区管委会、仙女湖风景名胜区管委会和高铁新区管委会辖区内的孔目江水体保护工作", .byReference, "本条例执行", false⟩
theorem rule_44f06a5d86ea_38 (e : Evidence) :
    review check_44f06a5d86ea_38 e = expected check_44f06a5d86ea_38 ↔ applies check_44f06a5d86ea_38 e :=
  conclusion_iff check_44f06a5d86ea_38 e
example : tests check_44f06a5d86ea_38 =
    [.refer, .outside, .pending, .notMatched, .pending, .refer, .refer, .refer, .refer, .refer, .refer] := by rfl

/- 《新余市爱国卫生工作条例》
https://flk.npc.gov.cn/detail?id=ff808181971b89730197c4c78be712c4
原文节选
第三十三条（节选）　高新技术产业开发区管委会、仙女湖风景名胜区管委会和高铁新区管委会开展爱国卫生工作参照本条例执行。
参照执行与事项核对
-/
def check_433548f44201_33 : Rule :=
  ⟨none, "高新技术产业开发区管委会、仙女湖风景名胜区管委会和高铁新区管委会开展爱国卫生工作", .byReference, "本条例执行", false⟩
theorem rule_433548f44201_33 (e : Evidence) :
    review check_433548f44201_33 e = expected check_433548f44201_33 ↔ applies check_433548f44201_33 e :=
  conclusion_iff check_433548f44201_33 e
example : tests check_433548f44201_33 =
    [.refer, .outside, .pending, .notMatched, .pending, .refer, .refer, .refer, .refer, .refer, .refer] := by rfl

end LocalLaw.Supplement
