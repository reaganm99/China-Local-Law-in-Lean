import LocalLaw.DistrictRemit

/- 仅核对节选中列出的主体、角色和事项。明列地域时另查地域。
管辖、层级、简称和适用前提由外部核实，不由分工推断其他机关的权限。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.DistrictRemit

/- 《黄石市市容和环境卫生管理条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54a6401a032bd2672295d
原文节选
第十五条（节选）　居（村）民委员会协助街道办事处、乡镇人民政府做好市容和环境卫生工作，
分工和事项分别核对
-/
def check_87aa5a181f3a_15 : Rule :=
  ⟨"居（村）民委员会", "", .assist, none, "街道办事处、乡镇人民政府做好市容和环境卫生工作"⟩
theorem rule_87aa5a181f3a_15 (e : Evidence) :
    review check_87aa5a181f3a_15 e = .matched ↔ confirmed check_87aa5a181f3a_15 e :=
  matched_iff check_87aa5a181f3a_15 e
example : tests check_87aa5a181f3a_15 =
    [.matched, .outside, .pending, .otherOffice, .pending, .otherTask, .pending,
     .matched, .matched, .pending, .otherRole, .otherRole, .matched, .otherRole, .otherRole] := by rfl

end LocalLaw.Supplement
