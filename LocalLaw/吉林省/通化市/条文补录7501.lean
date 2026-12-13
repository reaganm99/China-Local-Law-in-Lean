import LocalLaw.JointOffices

/- 按节选核对同案中是否有首列机构与所列协同机构共同办理的记录。
前文中的主体、管辖、权限、条件、期限和每个协同机构的身份另核。
资料不全时保留待核。未找到记录不等同于违法。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.JointOffices

/- 《通化市浑江流域水环境保护条例》
https://flk.npc.gov.cn/detail?id=ff80818180adcc8a0180d0c41aca6aa9
原文节选
第十七条（节选）　生态环境主管部门会同有关部门加强入河排污口监督管理，
会同机构与办理环节
-/
def check_8f5c0d76b74b_17 : Rule :=
  ⟨"生态环境主管部门", "有关部门", "加强入河排污口监督管理", false⟩
theorem rule_8f5c0d76b74b_17 (e : Evidence) :
    review check_8f5c0d76b74b_17 e = .matched ↔ confirmed check_8f5c0d76b74b_17 e :=
  matched_iff check_8f5c0d76b74b_17 e
example : tests check_8f5c0d76b74b_17 =
    [.matched, .missing, .missing, .missing, .matched, .missing, .missing, .missing,
     .pending, .outside, .pending, .missing, .matched] := by rfl

end LocalLaw.Supplement
