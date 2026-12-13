import LocalLaw.DistrictRemit

/- 仅核对节选中列出的主体、角色和事项。明列地域时另查地域。
管辖、层级、简称和适用前提由外部核实，不由分工推断其他机关的权限。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.DistrictRemit

/- 《潮州市文明行为促进条例》
https://flk.npc.gov.cn/detail?id=ff808181844232f7018556536beb2d7b
原文节选
第七条（节选）　村（居）民委员会协助各级政府和有关部门做好文明行为促进工作，
分工和事项分别核对
-/
def check_16a035487d98_7 : Rule :=
  ⟨"村（居）民委员会", "", .assist, none, "各级政府和有关部门做好文明行为促进工作"⟩
theorem rule_16a035487d98_7 (e : Evidence) :
    review check_16a035487d98_7 e = .matched ↔ confirmed check_16a035487d98_7 e :=
  matched_iff check_16a035487d98_7 e
example : tests check_16a035487d98_7 =
    [.matched, .outside, .pending, .otherOffice, .pending, .otherTask, .pending,
     .matched, .matched, .pending, .otherRole, .otherRole, .matched, .otherRole, .otherRole] := by rfl

end LocalLaw.Supplement
