import LocalLaw.DefinedSubjects

/- 本法规术语的局部归类。分别核对属类与限定该类别的完整短语。
并列主体仅作候选类别，任一类命中仍须核实限定语；全部否定才排除该类。
仅对同一对象使用，限定语内部的条件、例外和法律后果另核。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.DefinedSubjects

/- 《徐州市城市绿化条例》
https://flk.npc.gov.cn/detail?id=ff8081818b6b8423018b6ef931600a92
原文节选
第四十七条（节选）　本条例所称大修剪，是指为消除树木对环境的不利影响而进行的超出常规修剪技术规范要求的重度修剪行为。
定义的属类与限定语核对
-/
def check_8d4a2f4ec2d1_47 : Rule :=
  ⟨"大修剪", "为消除树木对环境的不利影响而进行的超出常规修剪技术规范要求", "重度修剪行为", []⟩
theorem rule_8d4a2f4ec2d1_47 (e : Evidence) :
    review check_8d4a2f4ec2d1_47 e = .matched ↔ fits check_8d4a2f4ec2d1_47 e :=
  matched_iff check_8d4a2f4ec2d1_47 e
example : tests check_8d4a2f4ec2d1_47 =
    [.matched, .missingCondition, .otherCategory, .neither, .pending, .pending,
     .otherCategory, .missingCondition, .outside, .pending, .matched, .otherCategory, .pending, .otherCategory] := by rfl

/- 《徐州市市区农贸市场管理条例》
https://flk.npc.gov.cn/detail?id=ff8081817e9b2546017efc61d6d954c9
原文节选
第三条（节选）　本条例所称的农贸市场，是指根据农贸市场专项规划设立，有固定场所与设施，主要用于农副产品现货交易的集市型场所。
定义的属类与限定语核对
-/
def check_43566d1db24d_3 : Rule :=
  ⟨"农贸市场", "根据农贸市场专项规划设立，有固定场所与设施，主要用于农副产品现货交易", "集市型场所", []⟩
theorem rule_43566d1db24d_3 (e : Evidence) :
    review check_43566d1db24d_3 e = .matched ↔ fits check_43566d1db24d_3 e :=
  matched_iff check_43566d1db24d_3 e
example : tests check_43566d1db24d_3 =
    [.matched, .missingCondition, .otherCategory, .neither, .pending, .pending,
     .otherCategory, .missingCondition, .outside, .pending, .matched, .otherCategory, .pending, .otherCategory] := by rfl

/- 《徐州市村集体经济组织财务管理条例》
https://flk.npc.gov.cn/detail?id=ff8081817e9b1ec8017efc42de006b01
原文节选
第二条（节选）　本条例所称村集体经济组织，是指村集体成员以生产资料集体所有制为基础建立的社区性合作经济组织。
定义的属类与限定语核对
-/
def check_430f518651dd_2 : Rule :=
  ⟨"村集体经济组织", "村集体成员以生产资料集体所有制为基础建立", "社区性合作经济组织", []⟩
theorem rule_430f518651dd_2 (e : Evidence) :
    review check_430f518651dd_2 e = .matched ↔ fits check_430f518651dd_2 e :=
  matched_iff check_430f518651dd_2 e
example : tests check_430f518651dd_2 =
    [.matched, .missingCondition, .otherCategory, .neither, .pending, .pending,
     .otherCategory, .missingCondition, .outside, .pending, .matched, .otherCategory, .pending, .otherCategory] := by rfl

/- 《徐州市爱国卫生管理条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127cad1680b3b
原文节选
第三条（节选）　本条例所称爱国卫生工作是指政府组织、全民参与，强化社会卫生意识，消除危害健康因素，改善环境质量和生活质量，提高全民卫生素质和健康水平的群众性活动。
定义的属类与限定语核对
-/
def check_e049e6c4dd10_3 : Rule :=
  ⟨"爱国卫生工作", "政府组织、全民参与，强化社会卫生意识，消除危害健康因素，改善环境质量和生活质量，提高全民卫生素质和健康水平", "群众性活动", []⟩
theorem rule_e049e6c4dd10_3 (e : Evidence) :
    review check_e049e6c4dd10_3 e = .matched ↔ fits check_e049e6c4dd10_3 e :=
  matched_iff check_e049e6c4dd10_3 e
example : tests check_e049e6c4dd10_3 =
    [.matched, .missingCondition, .otherCategory, .neither, .pending, .pending,
     .otherCategory, .missingCondition, .outside, .pending, .matched, .otherCategory, .pending, .otherCategory] := by rfl

end LocalLaw.Supplement
