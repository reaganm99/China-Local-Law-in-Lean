import LocalLaw.JointOffices

/- 按节选核对同案中是否有首列机构与所列协同机构共同办理的记录。
前文中的主体、管辖、权限、条件、期限和每个协同机构的身份另核。
资料不全时保留待核。未找到记录不等同于违法。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.JointOffices

/- 《石家庄市实施《中华人民共和国工会法》办法》
https://flk.npc.gov.cn/detail?id=ff808181927f12760192adbb74480560
原文节选
第十六条（节选）　工会会同用人单位加强对职工的思想政治引领，
会同机构与办理环节
-/
def check_43637c5b48e4_16 : Rule :=
  ⟨"工会", "用人单位", "加强对职工的思想政治引领", false⟩
theorem rule_43637c5b48e4_16 (e : Evidence) :
    review check_43637c5b48e4_16 e = .matched ↔ confirmed check_43637c5b48e4_16 e :=
  matched_iff check_43637c5b48e4_16 e
example : tests check_43637c5b48e4_16 =
    [.matched, .missing, .missing, .missing, .matched, .missing, .missing, .missing,
     .pending, .outside, .pending, .missing, .matched] := by rfl

end LocalLaw.Supplement
