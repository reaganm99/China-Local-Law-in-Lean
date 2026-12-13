import LocalLaw.DistrictRemit

/- 仅核对节选中列出的主体、角色和事项。明列地域时另查地域。
管辖、层级、简称和适用前提由外部核实，不由分工推断其他机关的权限。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.DistrictRemit

/- 《漯河市文明行为促进条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54a6401a08e29346e4cb9
原文节选
第六条（节选）　村（居）民委员会协助做好文明行为促进工作。
分工和事项分别核对
-/
def check_85561b286fe0_6 : Rule :=
  ⟨"村（居）民委员会", "", .assist, none, "做好文明行为促进工作"⟩
theorem rule_85561b286fe0_6 (e : Evidence) :
    review check_85561b286fe0_6 e = .matched ↔ confirmed check_85561b286fe0_6 e :=
  matched_iff check_85561b286fe0_6 e
example : tests check_85561b286fe0_6 =
    [.matched, .outside, .pending, .otherOffice, .pending, .otherTask, .pending,
     .matched, .matched, .pending, .otherRole, .otherRole, .matched, .otherRole, .otherRole] := by rfl

/- 《漯河市澧河集中式饮用水水源地保护条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54a6401a08e2a62cd4d1a
原文节选
第四条（节选）　相关村（居）民委员会协助做好水源地保护相关工作。
分工和事项分别核对
-/
def check_3f0334e0b49b_4 : Rule :=
  ⟨"相关村（居）民委员会", "", .assist, none, "做好水源地保护相关工作"⟩
theorem rule_3f0334e0b49b_4 (e : Evidence) :
    review check_3f0334e0b49b_4 e = .matched ↔ confirmed check_3f0334e0b49b_4 e :=
  matched_iff check_3f0334e0b49b_4 e
example : tests check_3f0334e0b49b_4 =
    [.matched, .outside, .pending, .otherOffice, .pending, .otherTask, .pending,
     .matched, .matched, .pending, .otherRole, .otherRole, .matched, .otherRole, .otherRole] := by rfl

end LocalLaw.Supplement
