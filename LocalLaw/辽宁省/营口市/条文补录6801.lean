import LocalLaw.DistrictRemit

/- 仅核对节选中列出的主体、角色和事项。明列地域时另查地域。
管辖、层级、简称和适用前提由外部核实，不由分工推断其他机关的权限。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.DistrictRemit

/- 《营口市大气污染防治条例》
https://flk.npc.gov.cn/detail?id=ff80808171ba0ccc0171c9b1b2bd0ed4
原文节选
第四十二条（节选）　市和县（市）区人民政府负责监督管理矿山环境综合整治工作，
分工和事项分别核对
-/
def check_326ad5b7b7fa_42 : Rule :=
  ⟨"市和县（市）区人民政府", "", .responsible, none, "监督管理矿山环境综合整治工作"⟩
theorem rule_326ad5b7b7fa_42 (e : Evidence) :
    review check_326ad5b7b7fa_42 e = .matched ↔ confirmed check_326ad5b7b7fa_42 e :=
  matched_iff check_326ad5b7b7fa_42 e
example : tests check_326ad5b7b7fa_42 =
    [.matched, .outside, .pending, .otherOffice, .pending, .otherTask, .pending,
     .matched, .matched, .pending, .matched, .otherRole, .otherRole, .otherRole, .otherRole] := by rfl

end LocalLaw.Supplement
