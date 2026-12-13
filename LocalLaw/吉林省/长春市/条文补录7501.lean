import LocalLaw.JointOffices

/- 按节选核对同案中是否有首列机构与所列协同机构共同办理的记录。
前文中的主体、管辖、权限、条件、期限和每个协同机构的身份另核。
资料不全时保留待核。未找到记录不等同于违法。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.JointOffices

/- 《长春市城市节约用水管理条例》
https://flk.npc.gov.cn/detail?id=4028abcc6127779301612886a0203e30
原文节选
第十条（节选）　市节约用水管理部门会同行业主管部门制定行业综合用水定额和单项用水定额，
会同机构与办理环节
-/
def check_fcab172d4a99_10 : Rule :=
  ⟨"市节约用水管理部门", "行业主管部门", "制定行业综合用水定额和单项用水定额", false⟩
theorem rule_fcab172d4a99_10 (e : Evidence) :
    review check_fcab172d4a99_10 e = .matched ↔ confirmed check_fcab172d4a99_10 e :=
  matched_iff check_fcab172d4a99_10 e
example : tests check_fcab172d4a99_10 =
    [.matched, .missing, .missing, .missing, .matched, .missing, .missing, .missing,
     .pending, .outside, .pending, .missing, .matched] := by rfl

end LocalLaw.Supplement
