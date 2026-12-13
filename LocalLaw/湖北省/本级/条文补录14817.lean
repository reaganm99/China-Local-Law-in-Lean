import LocalLaw.JointOffices

/- 按节选核对同案中是否有首列机构与所列协同机构共同办理的记录。
前文中的主体、管辖、权限、条件、期限和每个协同机构的身份另核。
资料不全时保留待核。未找到记录不等同于违法。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.JointOffices

/- 《湖北省地质环境管理条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54a6401a040d0dffd7dab
原文节选
第十一条（节选）　在地质灾害易发区划定地下水超采区和禁采区，由省自然资源主管部门提出，省水行政主管部门会同省自然资源主管部门和其他有关部门划定。
会同机构与办理环节
-/
def check_0c3a3bae48f9_11 : Rule :=
  ⟨"在地质灾害易发区划定地下水超采区和禁采区，由省自然资源主管部门提出，省水行政主管部门", "省自然资源主管部门和其他有关部门", "划定", false⟩
theorem rule_0c3a3bae48f9_11 (e : Evidence) :
    review check_0c3a3bae48f9_11 e = .matched ↔ confirmed check_0c3a3bae48f9_11 e :=
  matched_iff check_0c3a3bae48f9_11 e
example : tests check_0c3a3bae48f9_11 =
    [.matched, .missing, .missing, .missing, .matched, .missing, .missing, .missing,
     .pending, .outside, .pending, .missing, .matched] := by rfl

end LocalLaw.Supplement
