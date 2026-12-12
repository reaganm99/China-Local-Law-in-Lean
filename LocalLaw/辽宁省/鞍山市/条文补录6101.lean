import LocalLaw.FirstTwoItems

/- 限于第（一）、（二）项，列举归类、履行要求、禁止事项分别处理。
各项内部条件、替代方式、例外及实际发生情况由外部按全文核实。
未命中两项不能据以排除其余情形。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.FirstTwoItems

/- 《鞍山市城市市容和环境卫生管理条例》
https://flk.npc.gov.cn/detail?id=ff80818185c453880185c8c64af41285
原文节选
第五条（节选）　城市市容和环境卫生行政主管部门的主要职责是：（一）宣传、贯彻城市市容和环境卫生管理法规、规章；（二）编制城市市容和环境卫生的发展规划并组织实施；
列举前两项归类核对
-/
def check_04c0d6be4552_5 : Rule :=
  ⟨"城市市容和环境卫生行政主管部门的主要职责是", .member, "宣传、贯彻城市市容和环境卫生管理法规、规章", "编制城市市容和环境卫生的发展规划并组织实施"⟩
theorem rule_04c0d6be4552_5 (e : Evidence) (i : Position) :
    review check_04c0d6be4552_5 e i = .listed ↔
    e.applies check_04c0d6be4552_5 i (words check_04c0d6be4552_5 i) = .yes ∧
    e.fact check_04c0d6be4552_5 i (words check_04c0d6be4552_5 i) = .yes :=
  positive_iff check_04c0d6be4552_5 e i
example : tests check_04c0d6be4552_5 =
    [.listed, .noMatch, .noMatch, .listed, .pending, .listed, .listed, .pending,
     .outside, .noMatch, .noMatch, .outside, .pending, .noMatch, .noMatch, .pending] := by rfl

/- 《鞍山市物业管理条例》
https://flk.npc.gov.cn/detail?id=ff80818185c453880185c8bb4d9c1212
原文节选
第六条（节选）　市住房和城乡建设行政主管部门负责本市行政区域内物业管理活动的监督管理工作，履行下列职责：（一）制定本市物业管理相关政策并组织实施；（二）制定物业服务企业星级服务标准；
列举前两项归类核对
-/
def check_88c5a80c8c16_6 : Rule :=
  ⟨"市住房和城乡建设行政主管部门负责本市行政区域内物业管理活动的监督管理工作，履行下列职责", .member, "制定本市物业管理相关政策并组织实施", "制定物业服务企业星级服务标准"⟩
theorem rule_88c5a80c8c16_6 (e : Evidence) (i : Position) :
    review check_88c5a80c8c16_6 e i = .listed ↔
    e.applies check_88c5a80c8c16_6 i (words check_88c5a80c8c16_6 i) = .yes ∧
    e.fact check_88c5a80c8c16_6 i (words check_88c5a80c8c16_6 i) = .yes :=
  positive_iff check_88c5a80c8c16_6 e i
example : tests check_88c5a80c8c16_6 =
    [.listed, .noMatch, .noMatch, .listed, .pending, .listed, .listed, .pending,
     .outside, .noMatch, .noMatch, .outside, .pending, .noMatch, .noMatch, .pending] := by rfl

/- 《鞍山市物业管理条例》
https://flk.npc.gov.cn/detail?id=ff80818185c453880185c8bb4d9c1212
原文节选
第二十七条（节选）　归全体业主共有的配套设施设备主要包括：（一）物业服务用房；（二）门卫房、电话间、监控室、泵房、地面架空层、共用走廊；
列举前两项归类核对
-/
def check_88c5a80c8c16_27 : Rule :=
  ⟨"归全体业主共有的配套设施设备主要包括", .member, "物业服务用房", "门卫房、电话间、监控室、泵房、地面架空层、共用走廊"⟩
theorem rule_88c5a80c8c16_27 (e : Evidence) (i : Position) :
    review check_88c5a80c8c16_27 e i = .listed ↔
    e.applies check_88c5a80c8c16_27 i (words check_88c5a80c8c16_27 i) = .yes ∧
    e.fact check_88c5a80c8c16_27 i (words check_88c5a80c8c16_27 i) = .yes :=
  positive_iff check_88c5a80c8c16_27 e i
example : tests check_88c5a80c8c16_27 =
    [.listed, .noMatch, .noMatch, .listed, .pending, .listed, .listed, .pending,
     .outside, .noMatch, .noMatch, .outside, .pending, .noMatch, .noMatch, .pending] := by rfl

end LocalLaw.Supplement
