import LocalLaw.DefinedSubjects

/- 本法规术语的局部归类。分别核对属类与限定该类别的完整短语。
并列主体仅作候选类别，任一类命中仍须核实限定语；全部否定才排除该类。
仅对同一对象使用，限定语内部的条件、例外和法律后果另核。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.DefinedSubjects

/- 《四平市城乡规划监察条例》
https://flk.npc.gov.cn/detail?id=ff808081777d0c940177cdb0a0514fad
原文节选
第三条（节选）　本条例所称城乡规划监察，是指市城乡规划主管部门对公民、法人和其他组织遵守城乡规划情况进行监督检查，并对违法建设和违法建筑进行查处的行政执法活动。
定义的属类与限定语核对
-/
def check_238cbec332b4_3 : Rule :=
  ⟨"城乡规划监察", "市城乡规划主管部门对公民、法人和其他组织遵守城乡规划情况进行监督检查，并对违法建设和违法建筑进行查处", "行政执法活动", []⟩
theorem rule_238cbec332b4_3 (e : Evidence) :
    review check_238cbec332b4_3 e = .matched ↔ fits check_238cbec332b4_3 e :=
  matched_iff check_238cbec332b4_3 e
example : tests check_238cbec332b4_3 =
    [.matched, .missingCondition, .otherCategory, .neither, .pending, .pending,
     .otherCategory, .missingCondition, .outside, .pending, .matched, .otherCategory, .pending, .otherCategory] := by rfl

/- 《四平市市区住宅小区物业管理监督规定》
https://flk.npc.gov.cn/detail?id=ff8081817e5815dc017e7b6d9df74932
原文节选
第二条（节选）　本规定所称物业管理监督，是指物业管理监管部门对住宅小区物业服务人就物业管理区域内的建筑物、构筑物及其配套的设施设备和相关场地进行维修、养护，管理、维护环境卫生和相关秩序情况以及物业使用人遵守物业管理情况进行监督检查及其有关管理的活动。
定义的属类与限定语核对
-/
def check_b7b2a3de0bfb_2 : Rule :=
  ⟨"物业管理监督", "物业管理监管部门对住宅小区物业服务人就物业管理区域内的建筑物、构筑物及其配套的设施设备和相关场地进行维修、养护，管理、维护环境卫生和相关秩序情况以及物业使用人遵守物业管理情况进行监督检查及其有关管理", "活动", []⟩
theorem rule_b7b2a3de0bfb_2 (e : Evidence) :
    review check_b7b2a3de0bfb_2 e = .matched ↔ fits check_b7b2a3de0bfb_2 e :=
  matched_iff check_b7b2a3de0bfb_2 e
example : tests check_b7b2a3de0bfb_2 =
    [.matched, .missingCondition, .otherCategory, .neither, .pending, .pending,
     .otherCategory, .missingCondition, .outside, .pending, .matched, .otherCategory, .pending, .otherCategory] := by rfl

end LocalLaw.Supplement
