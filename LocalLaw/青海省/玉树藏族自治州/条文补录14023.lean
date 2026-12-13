import LocalLaw.JointOffices

/- 按节选核对同案中是否有首列机构与所列协同机构共同办理的记录。
前文中的主体、管辖、权限、条件、期限和每个协同机构的身份另核。
资料不全时保留待核。未找到记录不等同于违法。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.JointOffices

/- 《玉树藏族自治州传统村落保护条例》
https://flk.npc.gov.cn/detail?id=ff8081818ba41cb4018bae5b4aa93c30
原文节选
第十五条（节选）　州、县（市）人民政府住房和城乡建设主管部门会同相关部门建立传统村落保护发展专家库，
会同机构与办理环节
-/
def check_2523b0ec3d4b_15 : Rule :=
  ⟨"州、县（市）人民政府住房和城乡建设主管部门", "相关部门", "建立传统村落保护发展专家库", false⟩
theorem rule_2523b0ec3d4b_15 (e : Evidence) :
    review check_2523b0ec3d4b_15 e = .matched ↔ confirmed check_2523b0ec3d4b_15 e :=
  matched_iff check_2523b0ec3d4b_15 e
example : tests check_2523b0ec3d4b_15 =
    [.matched, .missing, .missing, .missing, .matched, .missing, .missing, .missing,
     .pending, .outside, .pending, .missing, .matched] := by rfl

end LocalLaw.Supplement
