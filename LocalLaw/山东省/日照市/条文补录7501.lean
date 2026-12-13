import LocalLaw.JointOffices

/- 按节选核对同案中是否有首列机构与所列协同机构共同办理的记录。
前文中的主体、管辖、权限、条件、期限和每个协同机构的身份另核。
资料不全时保留待核。未找到记录不等同于违法。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.JointOffices

/- 《日照市养老服务条例》
https://flk.npc.gov.cn/detail?id=ff8081817f245c9f017f24d0448e0a1b
原文节选
第三十条（节选）　市、县（区）民政部门应当会同市场监督管理部门、养老服务行业协会制定服务合同示范文本，
会同机构与办理环节
-/
def check_3d1a6aedcaf1_30 : Rule :=
  ⟨"市、县（区）民政部门应当", "市场监督管理部门、养老服务行业协会", "制定服务合同示范文本", false⟩
theorem rule_3d1a6aedcaf1_30 (e : Evidence) :
    review check_3d1a6aedcaf1_30 e = .matched ↔ confirmed check_3d1a6aedcaf1_30 e :=
  matched_iff check_3d1a6aedcaf1_30 e
example : tests check_3d1a6aedcaf1_30 =
    [.matched, .missing, .missing, .missing, .matched, .missing, .missing, .missing,
     .pending, .outside, .pending, .missing, .matched] := by rfl

end LocalLaw.Supplement
