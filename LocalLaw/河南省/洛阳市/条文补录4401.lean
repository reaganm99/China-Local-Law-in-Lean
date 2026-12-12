import LocalLaw.Coordination

/- 核对同一事项下参与双方与原文所列协作关系。协助、配合等关系按原文方向分别匹配。
“由”分支只核对列明的分工，“可以”不推定义务。“应当”和“必须”另核实际履行。
主体资格、未拆分的共同主体、任务中的限制、例外和后续独立程序须另核。
自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.Coordination

/- 《洛阳市法制宣传教育条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127d3fc191322
原文节选
第十六条（节选）　担任领导职务的国家工作人员的法律知识考试考核，由同级人民政府司法行政部门会同有关部门组织实施。
会同分工核对
-/
def check_745bc3093c10_16 : Rule := ⟨"担任领导职务的国家工作人员的法律知识考试考核，", "同级人民政府司法行政部门", .assignment, .joint, "有关部门", "组织实施"⟩
theorem rule_745bc3093c10_16 (e : Evidence) :
    review check_745bc3093c10_16 e = outcome .assignment (e check_745bc3093c10_16).performed ∧
      outcome .assignment (e check_745bc3093c10_16).performed ≠ .pending ↔
    corresponds check_745bc3093c10_16 e ∧ outcome .assignment (e check_745bc3093c10_16).performed ≠ .pending :=
  review_iff check_745bc3093c10_16 e
example : tests check_745bc3093c10_16 =
    [.assigned, .otherArrangement, .otherArrangement, .otherArrangement, .otherArrangement, .assigned, .assigned, .outside, .wrongFirst, .wrongPartner,
     .pending, .pending, .pending] := by rfl

end LocalLaw.Supplement
