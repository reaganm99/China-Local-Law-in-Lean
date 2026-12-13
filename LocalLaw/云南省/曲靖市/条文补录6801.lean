import LocalLaw.DistrictRemit

/- 仅核对节选中列出的主体、角色和事项。明列地域时另查地域。
管辖、层级、简称和适用前提由外部核实，不由分工推断其他机关的权限。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.DistrictRemit

/- 《曲靖市多元化解纠纷促进条例》
https://flk.npc.gov.cn/detail?id=ff8081817e9b2546017ea52cb4f77e96
原文节选
第六条（节选）　统筹协调多元化解纠纷工作的机构负责多元化解纠纷工作的协调指导、考核评估、督导检查，
分工和事项分别核对
-/
def check_4a84919ae7a7_6 : Rule :=
  ⟨"统筹协调多元化解纠纷工作的机构", "", .responsible, none, "多元化解纠纷工作的协调指导、考核评估、督导检查"⟩
theorem rule_4a84919ae7a7_6 (e : Evidence) :
    review check_4a84919ae7a7_6 e = .matched ↔ confirmed check_4a84919ae7a7_6 e :=
  matched_iff check_4a84919ae7a7_6 e
example : tests check_4a84919ae7a7_6 =
    [.matched, .outside, .pending, .otherOffice, .pending, .otherTask, .pending,
     .matched, .matched, .pending, .matched, .otherRole, .otherRole, .otherRole, .otherRole] := by rfl

end LocalLaw.Supplement
