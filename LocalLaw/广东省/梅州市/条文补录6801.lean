import LocalLaw.DistrictRemit

/- 仅核对节选中列出的主体、角色和事项。明列地域时另查地域。
管辖、层级、简称和适用前提由外部核实，不由分工推断其他机关的权限。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.DistrictRemit

/- 《梅州市农村生活垃圾管理条例》
https://flk.npc.gov.cn/detail?id=ff8081818c24e05b018ce707a58f5d0d
原文节选
第六条（节选）　村民委员会负责辖区内农村生活垃圾的源头减量、投放、清扫、收集等相关工作，
分工和明示地域核对
-/
def check_cf4c0f4f1741_6 : Rule :=
  ⟨"村民委员会", "", .responsible, (some "辖区内"), "农村生活垃圾的源头减量、投放、清扫、收集等相关工作"⟩
theorem rule_cf4c0f4f1741_6 (e : Evidence) :
    review check_cf4c0f4f1741_6 e = .matched ↔ confirmed check_cf4c0f4f1741_6 e :=
  matched_iff check_cf4c0f4f1741_6 e
example : tests check_cf4c0f4f1741_6 =
    [.matched, .outside, .pending, .otherOffice, .pending, .otherTask, .pending,
     .outsideArea, .pending, .pending, .matched, .otherRole, .otherRole, .otherRole, .otherRole] := by rfl

/- 《梅州市青少年足球发展促进条例》
https://flk.npc.gov.cn/detail?id=ff808181927f1276019429d200022c69
原文节选
第五条（节选）　村（居）民委员会协助本村（居）足球事业发展，
分工和事项分别核对
-/
def check_3a98f472df22_5 : Rule :=
  ⟨"村（居）民委员会", "", .assist, none, "本村（居）足球事业发展"⟩
theorem rule_3a98f472df22_5 (e : Evidence) :
    review check_3a98f472df22_5 e = .matched ↔ confirmed check_3a98f472df22_5 e :=
  matched_iff check_3a98f472df22_5 e
example : tests check_3a98f472df22_5 =
    [.matched, .outside, .pending, .otherOffice, .pending, .otherTask, .pending,
     .matched, .matched, .pending, .otherRole, .otherRole, .matched, .otherRole, .otherRole] := by rfl

end LocalLaw.Supplement
