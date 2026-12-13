import LocalLaw.JointOffices

/- 按节选核对同案中是否有首列机构与所列协同机构共同办理的记录。
前文中的主体、管辖、权限、条件、期限和每个协同机构的身份另核。
资料不全时保留待核。未找到记录不等同于违法。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.JointOffices

/- 《乌兰察布市粉尘污染防治条例》
https://flk.npc.gov.cn/detail?id=ff808181a1cf04ce01a21043f8920479
原文节选
第二十五条（节选）　市人民政府生态环境部门会同呼和浩特市、包头市、鄂尔多斯市人民政府生态环境部门建立污染监督管理工作沟通协调机制，
会同机构与办理环节
-/
def check_0caaa235db99_25 : Rule :=
  ⟨"市人民政府生态环境部门", "呼和浩特市、包头市、鄂尔多斯市人民政府生态环境部门", "建立污染监督管理工作沟通协调机制", false⟩
theorem rule_0caaa235db99_25 (e : Evidence) :
    review check_0caaa235db99_25 e = .matched ↔ confirmed check_0caaa235db99_25 e :=
  matched_iff check_0caaa235db99_25 e
example : tests check_0caaa235db99_25 =
    [.matched, .missing, .missing, .missing, .matched, .missing, .missing, .missing,
     .pending, .outside, .pending, .missing, .matched] := by rfl

end LocalLaw.Supplement
