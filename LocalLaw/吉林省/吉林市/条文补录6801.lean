import LocalLaw.DistrictRemit

/- 仅核对节选中列出的主体、角色和事项。明列地域时另查地域。
管辖、层级、简称和适用前提由外部核实，不由分工推断其他机关的权限。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.DistrictRemit

/- 《吉林市人民代表大会专门委员会工作条例》
https://flk.npc.gov.cn/detail?id=ff8081818a1cb709018a2bf66de55470
原文节选
第十五条（节选）　其他各专门委员会及常务委员会有关工作机构依法协助财政经济委员会开展有关具体监督工作。
分工和事项分别核对
-/
def check_64dc60b689b6_15 : Rule :=
  ⟨"其他各专门委员会及常务委员会有关工作机构", "依法", .assist, none, "财政经济委员会开展有关具体监督工作"⟩
theorem rule_64dc60b689b6_15 (e : Evidence) :
    review check_64dc60b689b6_15 e = .matched ↔ confirmed check_64dc60b689b6_15 e :=
  matched_iff check_64dc60b689b6_15 e
example : tests check_64dc60b689b6_15 =
    [.matched, .outside, .pending, .otherOffice, .pending, .otherTask, .pending,
     .matched, .matched, .pending, .otherRole, .otherRole, .matched, .otherRole, .otherRole] := by rfl

end LocalLaw.Supplement
