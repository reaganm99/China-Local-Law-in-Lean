import LocalLaw.JointOffices

/- 按节选核对同案中是否有首列机构与所列协同机构共同办理的记录。
前文中的主体、管辖、权限、条件、期限和每个协同机构的身份另核。
资料不全时保留待核。未找到记录不等同于违法。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.JointOffices

/- 《松原市农村道路交通安全治理条例》
https://flk.npc.gov.cn/detail?id=ff8081817e9b2546017ea3abaa8a4145
原文节选
第九条（节选）　市、县（市、区）人民政府教育部门会同有关部门加强学校强化对校车及驾驶人的安全管理，
会同机构与办理环节
-/
def check_76077ec60450_9 : Rule :=
  ⟨"市、县（市、区）人民政府教育部门", "有关部门", "加强学校强化对校车及驾驶人的安全管理", false⟩
theorem rule_76077ec60450_9 (e : Evidence) :
    review check_76077ec60450_9 e = .matched ↔ confirmed check_76077ec60450_9 e :=
  matched_iff check_76077ec60450_9 e
example : tests check_76077ec60450_9 =
    [.matched, .missing, .missing, .missing, .matched, .missing, .missing, .missing,
     .pending, .outside, .pending, .missing, .matched] := by rfl

end LocalLaw.Supplement
