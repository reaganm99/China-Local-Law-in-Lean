import LocalLaw.JointOffices

/- 按节选核对同案中是否有首列机构与所列协同机构共同办理的记录。
前文中的主体、管辖、权限、条件、期限和每个协同机构的身份另核。
资料不全时保留待核。未找到记录不等同于违法。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.JointOffices

/- 《泰州市历史文化名城名镇保护条例》
https://flk.npc.gov.cn/detail?id=2c90e5bb65c68cfd0167e01672444421
原文节选
第十六条（节选）　历史地段、历史建筑保护规划由城乡规划主管部门会同文化（文物）主管部门组织编制，
会同机构与办理环节
-/
def check_906544868dc1_16 : Rule :=
  ⟨"历史地段、历史建筑保护规划由城乡规划主管部门", "文化（文物）主管部门", "组织编制", false⟩
theorem rule_906544868dc1_16 (e : Evidence) :
    review check_906544868dc1_16 e = .matched ↔ confirmed check_906544868dc1_16 e :=
  matched_iff check_906544868dc1_16 e
example : tests check_906544868dc1_16 =
    [.matched, .missing, .missing, .missing, .matched, .missing, .missing, .missing,
     .pending, .outside, .pending, .missing, .matched] := by rfl

end LocalLaw.Supplement
