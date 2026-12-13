import LocalLaw.JointOffices

/- 按节选核对同案中是否有首列机构与所列协同机构共同办理的记录。
前文中的主体、管辖、权限、条件、期限和每个协同机构的身份另核。
资料不全时保留待核。未找到记录不等同于违法。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.JointOffices

/- 《邯郸市见义勇为人员奖励和保障条例》
https://flk.npc.gov.cn/detail?id=ff8081818c24e05b018ca538a6960270
原文节选
第十六条（节选）　见义勇为人员奖励的具体标准，由市、县级承担平安建设职能的领导机构会同有关部门、见义勇为工作协会拟定，
会同机构与办理环节
-/
def check_4c1e339b97ca_16 : Rule :=
  ⟨"见义勇为人员奖励的具体标准，由市、县级承担平安建设职能的领导机构", "有关部门、见义勇为工作协会", "拟定", false⟩
theorem rule_4c1e339b97ca_16 (e : Evidence) :
    review check_4c1e339b97ca_16 e = .matched ↔ confirmed check_4c1e339b97ca_16 e :=
  matched_iff check_4c1e339b97ca_16 e
example : tests check_4c1e339b97ca_16 =
    [.matched, .missing, .missing, .missing, .matched, .missing, .missing, .missing,
     .pending, .outside, .pending, .missing, .matched] := by rfl

end LocalLaw.Supplement
