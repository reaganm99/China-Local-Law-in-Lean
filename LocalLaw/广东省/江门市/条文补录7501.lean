import LocalLaw.JointOffices

/- 按节选核对同案中是否有首列机构与所列协同机构共同办理的记录。
前文中的主体、管辖、权限、条件、期限和每个协同机构的身份另核。
资料不全时保留待核。未找到记录不等同于违法。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.JointOffices

/- 《江门市固体废物污染防治区域协同规定》
https://flk.npc.gov.cn/detail?id=ff8081819b697249019bc4920e5f2fb1
原文节选
第十七条（节选）　市人民代表大会常务委员会会同珠海市、中山市人民代表大会常务委员会建立协同监督机制，
会同机构与办理环节
-/
def check_f2f44e37ceb2_17 : Rule :=
  ⟨"市人民代表大会常务委员会", "珠海市、中山市人民代表大会常务委员会", "建立协同监督机制", false⟩
theorem rule_f2f44e37ceb2_17 (e : Evidence) :
    review check_f2f44e37ceb2_17 e = .matched ↔ confirmed check_f2f44e37ceb2_17 e :=
  matched_iff check_f2f44e37ceb2_17 e
example : tests check_f2f44e37ceb2_17 =
    [.matched, .missing, .missing, .missing, .matched, .missing, .missing, .missing,
     .pending, .outside, .pending, .missing, .matched] := by rfl

end LocalLaw.Supplement
