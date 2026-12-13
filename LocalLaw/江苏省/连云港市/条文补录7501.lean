import LocalLaw.JointOffices

/- 按节选核对同案中是否有首列机构与所列协同机构共同办理的记录。
前文中的主体、管辖、权限、条件、期限和每个协同机构的身份另核。
资料不全时保留待核。未找到记录不等同于违法。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.JointOffices

/- 《连云港市东海水晶产业发展促进条例》
https://flk.npc.gov.cn/detail?id=ff8081819b697220019b7366edf40b65
原文节选
第二十九条（节选）　市、东海县科技部门应当会同发展和改革、工业和信息化、文化广电和旅游等部门健全东海水晶产业自主创新体系，
会同机构与办理环节
-/
def check_8bf48785989b_29 : Rule :=
  ⟨"市、东海县科技部门应当", "发展和改革、工业和信息化、文化广电和旅游等部门", "健全东海水晶产业自主创新体系", false⟩
theorem rule_8bf48785989b_29 (e : Evidence) :
    review check_8bf48785989b_29 e = .matched ↔ confirmed check_8bf48785989b_29 e :=
  matched_iff check_8bf48785989b_29 e
example : tests check_8bf48785989b_29 =
    [.matched, .missing, .missing, .missing, .matched, .missing, .missing, .missing,
     .pending, .outside, .pending, .missing, .matched] := by rfl

end LocalLaw.Supplement
