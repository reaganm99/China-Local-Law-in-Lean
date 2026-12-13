import LocalLaw.JointOffices

/- 按节选核对同案中是否有首列机构与所列协同机构共同办理的记录。
前文中的主体、管辖、权限、条件、期限和每个协同机构的身份另核。
资料不全时保留待核。未找到记录不等同于违法。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.JointOffices

/- 《抚顺市噪声污染防治条例》
https://flk.npc.gov.cn/detail?id=ff808181927f0e7b019469d156f16d6e
原文节选
第十五条（节选）　在举行中、高等学校招生统一考试期间，市、县（区）教育部门会同有关部门协调联动，
会同机构与办理环节
-/
def check_eddb072bf372_15 : Rule :=
  ⟨"在举行中、高等学校招生统一考试期间，市、县（区）教育部门", "有关部门", "协调联动", false⟩
theorem rule_eddb072bf372_15 (e : Evidence) :
    review check_eddb072bf372_15 e = .matched ↔ confirmed check_eddb072bf372_15 e :=
  matched_iff check_eddb072bf372_15 e
example : tests check_eddb072bf372_15 =
    [.matched, .missing, .missing, .missing, .matched, .missing, .missing, .missing,
     .pending, .outside, .pending, .missing, .matched] := by rfl

end LocalLaw.Supplement
