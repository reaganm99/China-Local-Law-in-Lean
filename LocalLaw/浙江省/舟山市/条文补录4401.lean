import LocalLaw.Coordination

/- 核对同一事项下参与双方与原文所列协作关系。协助、配合等关系按原文方向分别匹配。
“由”分支只核对列明的分工，“可以”不推定义务。“应当”和“必须”另核实际履行。
主体资格、未拆分的共同主体、任务中的限制、例外和后续独立程序须另核。
自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.Coordination

/- 《舟山市文明行为促进条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54a6401a06b7e1d3c1343
原文节选
第三十一条（节选）　市、县（区）设立不文明行为曝光平台，由市、县（区）精神文明建设工作机构会同相关部门组织实施。
会同分工核对
-/
def check_93f0a4f444e3_31 : Rule := ⟨"市、县（区）设立不文明行为曝光平台，", "市、县（区）精神文明建设工作机构", .assignment, .joint, "相关部门", "组织实施"⟩
theorem rule_93f0a4f444e3_31 (e : Evidence) :
    review check_93f0a4f444e3_31 e = outcome .assignment (e check_93f0a4f444e3_31).performed ∧
      outcome .assignment (e check_93f0a4f444e3_31).performed ≠ .pending ↔
    corresponds check_93f0a4f444e3_31 e ∧ outcome .assignment (e check_93f0a4f444e3_31).performed ≠ .pending :=
  review_iff check_93f0a4f444e3_31 e
example : tests check_93f0a4f444e3_31 =
    [.assigned, .otherArrangement, .otherArrangement, .otherArrangement, .otherArrangement, .assigned, .assigned, .outside, .wrongFirst, .wrongPartner,
     .pending, .pending, .pending] := by rfl

end LocalLaw.Supplement
