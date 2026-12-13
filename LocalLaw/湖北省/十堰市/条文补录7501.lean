import LocalLaw.JointOffices

/- 按节选核对同案中是否有首列机构与所列协同机构共同办理的记录。
前文中的主体、管辖、权限、条件、期限和每个协同机构的身份另核。
资料不全时保留待核。未找到记录不等同于违法。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.JointOffices

/- 《十堰市文明行为促进条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54ab801a08e359b2e65a7
原文节选
第二十五条（节选）　市、县（市、区）精神文明建设工作机构应当会同有关部门采取多种方式和途径，
会同机构与办理环节
-/
def check_5a029a726531_25 : Rule :=
  ⟨"市、县（市、区）精神文明建设工作机构应当", "有关部门", "采取多种方式和途径", false⟩
theorem rule_5a029a726531_25 (e : Evidence) :
    review check_5a029a726531_25 e = .matched ↔ confirmed check_5a029a726531_25 e :=
  matched_iff check_5a029a726531_25 e
example : tests check_5a029a726531_25 =
    [.matched, .missing, .missing, .missing, .matched, .missing, .missing, .missing,
     .pending, .outside, .pending, .missing, .matched] := by rfl

end LocalLaw.Supplement
