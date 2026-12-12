import LocalLaw.Coordination

/- 核对同一事项下参与双方与原文所列协作关系。协助、配合等关系按原文方向分别匹配。
“由”分支只核对列明的分工，“可以”不推定义务。“应当”和“必须”另核实际履行。
主体资格、未拆分的共同主体、任务中的限制、例外和后续独立程序须另核。
自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.Coordination

/- 《淄博市基本农田保护办法》
https://flk.npc.gov.cn/detail?id=ff8080816eb1afb8016ec092b11d02e7
原文节选
第八条（节选）　基本农田保护区的划定工作以乡（镇）为单位进行，由区（县）土地行政主管部门会同农业行政主管部门组织实施。
会同分工核对
-/
def check_ec16154cc421_8 : Rule := ⟨"基本农田保护区的划定工作以乡（镇）为单位进行，", "区（县）土地行政主管部门", .assignment, .joint, "农业行政主管部门", "组织实施"⟩
theorem rule_ec16154cc421_8 (e : Evidence) :
    review check_ec16154cc421_8 e = outcome .assignment (e check_ec16154cc421_8).performed ∧
      outcome .assignment (e check_ec16154cc421_8).performed ≠ .pending ↔
    corresponds check_ec16154cc421_8 e ∧ outcome .assignment (e check_ec16154cc421_8).performed ≠ .pending :=
  review_iff check_ec16154cc421_8 e
example : tests check_ec16154cc421_8 =
    [.assigned, .otherArrangement, .otherArrangement, .otherArrangement, .otherArrangement, .assigned, .assigned, .outside, .wrongFirst, .wrongPartner,
     .pending, .pending, .pending] := by rfl

/- 《淄博市新型墙体材料发展应用与民用建筑节能条例》
https://flk.npc.gov.cn/detail?id=ff80808175265dd401758d0e5ecd5621
原文节选
第二十九条（节选）　市、区县节能工作主管部门应当会同同级住房城乡建设行政主管部门，确定本行政区域内的公共建筑重点用能单位及其年度用能限额。
会同办理义务核对
-/
def check_9dc7230bb69a_29 : Rule := ⟨"", "市、区县节能工作主管部门", .duty, .joint, "同级住房城乡建设行政主管部门", "确定本行政区域内的公共建筑重点用能单位及其年度用能限额"⟩
theorem rule_9dc7230bb69a_29 (e : Evidence) :
    review check_9dc7230bb69a_29 e = outcome .duty (e check_9dc7230bb69a_29).performed ∧
      outcome .duty (e check_9dc7230bb69a_29).performed ≠ .pending ↔
    corresponds check_9dc7230bb69a_29 e ∧ outcome .duty (e check_9dc7230bb69a_29).performed ≠ .pending :=
  review_iff check_9dc7230bb69a_29 e
example : tests check_9dc7230bb69a_29 =
    [.fulfilled, .otherArrangement, .otherArrangement, .otherArrangement, .otherArrangement, .notFulfilled, .pending, .outside, .wrongFirst, .wrongPartner,
     .pending, .pending, .pending] := by rfl

end LocalLaw.Supplement
