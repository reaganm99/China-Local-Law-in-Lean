import LocalLaw.DistrictRemit

/- 仅核对节选中列出的主体、角色和事项。明列地域时另查地域。
管辖、层级、简称和适用前提由外部核实，不由分工推断其他机关的权限。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.DistrictRemit

/- 《玉树藏族自治州城镇管理条例》
https://flk.npc.gov.cn/detail?id=ff808081736bb19d01740fbd1cd25a2c
原文节选
第十四条（节选）　居（村）民委员会协助镇人民政府、街道办事处和有关部门开展城镇管理工作，
分工和事项分别核对
-/
def check_925c3ed63582_14 : Rule :=
  ⟨"居（村）民委员会", "", .assist, none, "镇人民政府、街道办事处和有关部门开展城镇管理工作"⟩
theorem rule_925c3ed63582_14 (e : Evidence) :
    review check_925c3ed63582_14 e = .matched ↔ confirmed check_925c3ed63582_14 e :=
  matched_iff check_925c3ed63582_14 e
example : tests check_925c3ed63582_14 =
    [.matched, .outside, .pending, .otherOffice, .pending, .otherTask, .pending,
     .matched, .matched, .pending, .otherRole, .otherRole, .matched, .otherRole, .otherRole] := by rfl

end LocalLaw.Supplement
