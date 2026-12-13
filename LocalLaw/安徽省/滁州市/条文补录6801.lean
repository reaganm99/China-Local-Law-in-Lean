import LocalLaw.DistrictRemit

/- 仅核对节选中列出的主体、角色和事项。明列地域时另查地域。
管辖、层级、简称和适用前提由外部核实，不由分工推断其他机关的权限。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.DistrictRemit

/- 《滁州市扬尘污染防治条例》
https://flk.npc.gov.cn/detail?id=2c90e5ba65c68cf70167e316ae3c4590
原文节选
第七条（节选）　村（居）民委员会应当协助开展扬尘污染防治工作，
分工和事项分别核对
-/
def check_ad7f44e6dc70_7 : Rule :=
  ⟨"村（居）民委员会", "应当", .assist, none, "开展扬尘污染防治工作"⟩
theorem rule_ad7f44e6dc70_7 (e : Evidence) :
    review check_ad7f44e6dc70_7 e = .matched ↔ confirmed check_ad7f44e6dc70_7 e :=
  matched_iff check_ad7f44e6dc70_7 e
example : tests check_ad7f44e6dc70_7 =
    [.matched, .outside, .pending, .otherOffice, .pending, .otherTask, .pending,
     .matched, .matched, .pending, .otherRole, .otherRole, .matched, .otherRole, .otherRole] := by rfl

end LocalLaw.Supplement
