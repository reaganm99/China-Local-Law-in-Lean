import LocalLaw.DistrictRemit

/- 仅核对节选中列出的主体、角色和事项。明列地域时另查地域。
管辖、层级、简称和适用前提由外部核实，不由分工推断其他机关的权限。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.DistrictRemit

/- 《咸宁市农村生活垃圾治理条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54a6401a04745dd4931ea
原文节选
第六条（节选）　村（居）民委员会组织开展本村（社区）农村生活垃圾治理工作，
分工和事项分别核对
-/
def check_1e8ce9ade0f5_6 : Rule :=
  ⟨"村（居）民委员会", "", .organize, none, "开展本村（社区）农村生活垃圾治理工作"⟩
theorem rule_1e8ce9ade0f5_6 (e : Evidence) :
    review check_1e8ce9ade0f5_6 e = .matched ↔ confirmed check_1e8ce9ade0f5_6 e :=
  matched_iff check_1e8ce9ade0f5_6 e
example : tests check_1e8ce9ade0f5_6 =
    [.matched, .outside, .pending, .otherOffice, .pending, .otherTask, .pending,
     .matched, .matched, .pending, .otherRole, .otherRole, .otherRole, .matched, .otherRole] := by rfl

/- 《咸宁市城区山体保护条例》
https://flk.npc.gov.cn/detail?id=2c90e5ba681ce0d4016874c3116915ed
原文节选
第六条（节选）　村（居）民委员会协助乡（镇）人民政府、街道办事处做好本集体所有的山体保护工作，
分工和事项分别核对
-/
def check_a8a6ce332521_6 : Rule :=
  ⟨"村（居）民委员会", "", .assist, none, "乡（镇）人民政府、街道办事处做好本集体所有的山体保护工作"⟩
theorem rule_a8a6ce332521_6 (e : Evidence) :
    review check_a8a6ce332521_6 e = .matched ↔ confirmed check_a8a6ce332521_6 e :=
  matched_iff check_a8a6ce332521_6 e
example : tests check_a8a6ce332521_6 =
    [.matched, .outside, .pending, .otherOffice, .pending, .otherTask, .pending,
     .matched, .matched, .pending, .otherRole, .otherRole, .matched, .otherRole, .otherRole] := by rfl

end LocalLaw.Supplement
