import LocalLaw.JointOffices

/- 按节选核对同案中是否有首列机构与所列协同机构共同办理的记录。
前文中的主体、管辖、权限、条件、期限和每个协同机构的身份另核。
资料不全时保留待核。未找到记录不等同于违法。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.JointOffices

/- 《滁州市促进光伏产业高质量发展条例》
https://flk.npc.gov.cn/detail?id=ff808181927f093101941b0ffb0768a7
原文节选
第九条（节选）　市发展和改革部门会同工业和信息化、科技等部门组织编制光伏产业发展规划，
会同机构与办理环节
-/
def check_b70f48f99b83_9 : Rule :=
  ⟨"市发展和改革部门", "工业和信息化、科技等部门", "组织编制光伏产业发展规划", false⟩
theorem rule_b70f48f99b83_9 (e : Evidence) :
    review check_b70f48f99b83_9 e = .matched ↔ confirmed check_b70f48f99b83_9 e :=
  matched_iff check_b70f48f99b83_9 e
example : tests check_b70f48f99b83_9 =
    [.matched, .missing, .missing, .missing, .matched, .missing, .missing, .missing,
     .pending, .outside, .pending, .missing, .matched] := by rfl

end LocalLaw.Supplement
