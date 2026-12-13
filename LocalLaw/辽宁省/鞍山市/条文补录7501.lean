import LocalLaw.JointOffices

/- 按节选核对同案中是否有首列机构与所列协同机构共同办理的记录。
前文中的主体、管辖、权限、条件、期限和每个协同机构的身份另核。
资料不全时保留待核。未找到记录不等同于违法。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.JointOffices

/- 《鞍山市工业遗产保护条例》
https://flk.npc.gov.cn/detail?id=ff80818179c0e42e0179c55214eb0488
原文节选
第十条（节选）　市、县（市）区工业和信息化主管部门会同有关部门组织实施工业遗产调查、认定、推荐申报等工作。
会同机构与办理环节
-/
def check_217b2e9e0490_10 : Rule :=
  ⟨"市、县（市）区工业和信息化主管部门", "有关部门", "组织实施工业遗产调查、认定、推荐申报等工作", false⟩
theorem rule_217b2e9e0490_10 (e : Evidence) :
    review check_217b2e9e0490_10 e = .matched ↔ confirmed check_217b2e9e0490_10 e :=
  matched_iff check_217b2e9e0490_10 e
example : tests check_217b2e9e0490_10 =
    [.matched, .missing, .missing, .missing, .matched, .missing, .missing, .missing,
     .pending, .outside, .pending, .missing, .matched] := by rfl

end LocalLaw.Supplement
