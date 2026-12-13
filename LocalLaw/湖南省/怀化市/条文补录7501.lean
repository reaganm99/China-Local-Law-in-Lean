import LocalLaw.JointOffices

/- 按节选核对同案中是否有首列机构与所列协同机构共同办理的记录。
前文中的主体、管辖、权限、条件、期限和每个协同机构的身份另核。
资料不全时保留待核。未找到记录不等同于违法。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.JointOffices

/- 《怀化市传统村落保护条例》
https://flk.npc.gov.cn/detail?id=ff80808172b5f6e30172bfdc4c2d0566
原文节选
第八条（节选）　县（市、区）人民政府住房和城乡建设主管部门应当会同文化旅游、自然资源和规划等有关主管部门在本条例施行后一年内组织编制或者修改完善传统村落保护发展规划。
会同机构与办理环节
-/
def check_d9d0476b263e_8 : Rule :=
  ⟨"县（市、区）人民政府住房和城乡建设主管部门应当", "文化旅游、自然资源和规划等有关主管部门在本条例施行后一年内组织", "编制或者修改完善传统村落保护发展规划", false⟩
theorem rule_d9d0476b263e_8 (e : Evidence) :
    review check_d9d0476b263e_8 e = .matched ↔ confirmed check_d9d0476b263e_8 e :=
  matched_iff check_d9d0476b263e_8 e
example : tests check_d9d0476b263e_8 =
    [.matched, .missing, .missing, .missing, .matched, .missing, .missing, .missing,
     .pending, .outside, .pending, .missing, .matched] := by rfl

end LocalLaw.Supplement
