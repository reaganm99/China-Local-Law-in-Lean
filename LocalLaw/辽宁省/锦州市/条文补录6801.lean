import LocalLaw.DistrictRemit

/- 仅核对节选中列出的主体、角色和事项。明列地域时另查地域。
管辖、层级、简称和适用前提由外部核实，不由分工推断其他机关的权限。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.DistrictRemit

/- 《锦州市人民代表大会及其常务委员会立法条例》
https://flk.npc.gov.cn/detail?id=ff8081818f19d612018fa5a5e62435a7
原文节选
第十四条（节选）　常务委员会法制工作机构负责对提出的立法项目建议进行初步审查，
分工和事项分别核对
-/
def check_66e50e816a9c_14 : Rule :=
  ⟨"常务委员会法制工作机构", "", .responsible, none, "对提出的立法项目建议进行初步审查"⟩
theorem rule_66e50e816a9c_14 (e : Evidence) :
    review check_66e50e816a9c_14 e = .matched ↔ confirmed check_66e50e816a9c_14 e :=
  matched_iff check_66e50e816a9c_14 e
example : tests check_66e50e816a9c_14 =
    [.matched, .outside, .pending, .otherOffice, .pending, .otherTask, .pending,
     .matched, .matched, .pending, .matched, .otherRole, .otherRole, .otherRole, .otherRole] := by rfl

end LocalLaw.Supplement
