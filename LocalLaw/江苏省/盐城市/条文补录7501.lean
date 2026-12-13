import LocalLaw.JointOffices

/- 按节选核对同案中是否有首列机构与所列协同机构共同办理的记录。
前文中的主体、管辖、权限、条件、期限和每个协同机构的身份另核。
资料不全时保留待核。未找到记录不等同于违法。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.JointOffices

/- 《盐城市养老服务条例》
https://flk.npc.gov.cn/detail?id=ff8081817e008eb5017e0aa70b34290e
原文节选
第五十条（节选）　市、县（市、区）人民政府民政部门会同人力资源和社会保障、教育、商务等部门建立健全养老服务人才培养、使用、评价和激励机制，
会同机构与办理环节
-/
def check_b2f8fe3a0bd9_50 : Rule :=
  ⟨"市、县（市、区）人民政府民政部门", "人力资源和社会保障、教育、商务等部门", "建立健全养老服务人才培养、使用、评价和激励机制", false⟩
theorem rule_b2f8fe3a0bd9_50 (e : Evidence) :
    review check_b2f8fe3a0bd9_50 e = .matched ↔ confirmed check_b2f8fe3a0bd9_50 e :=
  matched_iff check_b2f8fe3a0bd9_50 e
example : tests check_b2f8fe3a0bd9_50 =
    [.matched, .missing, .missing, .missing, .matched, .missing, .missing, .missing,
     .pending, .outside, .pending, .missing, .matched] := by rfl

end LocalLaw.Supplement
