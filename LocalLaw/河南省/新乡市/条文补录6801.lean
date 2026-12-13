import LocalLaw.DistrictRemit

/- 仅核对节选中列出的主体、角色和事项。明列地域时另查地域。
管辖、层级、简称和适用前提由外部核实，不由分工推断其他机关的权限。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.DistrictRemit

/- 《新乡市北部矿山生态保护与修复条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54a6401a06f4c51bb23d7
原文节选
第二十一条（节选）　北部矿山所在地县级人民政府组织实施的矿山生态修复工程中，
分工和事项分别核对
-/
def check_01f1c77c94f8_21 : Rule :=
  ⟨"北部矿山所在地县级人民政府", "", .organize, none, "实施的矿山生态修复工程中"⟩
theorem rule_01f1c77c94f8_21 (e : Evidence) :
    review check_01f1c77c94f8_21 e = .matched ↔ confirmed check_01f1c77c94f8_21 e :=
  matched_iff check_01f1c77c94f8_21 e
example : tests check_01f1c77c94f8_21 =
    [.matched, .outside, .pending, .otherOffice, .pending, .otherTask, .pending,
     .matched, .matched, .pending, .otherRole, .otherRole, .otherRole, .matched, .otherRole] := by rfl

end LocalLaw.Supplement
