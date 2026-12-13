import LocalLaw.DistrictRemit

/- 仅核对节选中列出的主体、角色和事项。明列地域时另查地域。
管辖、层级、简称和适用前提由外部核实，不由分工推断其他机关的权限。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.DistrictRemit

/- 《中卫市湿地保护条例》
https://flk.npc.gov.cn/detail?id=ff8081818c24da9e018c81516d4330aa
原文节选
第六条（节选）　乡（镇）人民政府组织群众做好湿地保护相关工作，
分工和事项分别核对
-/
def check_cbccb66906a4_6 : Rule :=
  ⟨"乡（镇）人民政府", "", .organize, none, "群众做好湿地保护相关工作"⟩
theorem rule_cbccb66906a4_6 (e : Evidence) :
    review check_cbccb66906a4_6 e = .matched ↔ confirmed check_cbccb66906a4_6 e :=
  matched_iff check_cbccb66906a4_6 e
example : tests check_cbccb66906a4_6 =
    [.matched, .outside, .pending, .otherOffice, .pending, .otherTask, .pending,
     .matched, .matched, .pending, .otherRole, .otherRole, .otherRole, .matched, .otherRole] := by rfl

end LocalLaw.Supplement
