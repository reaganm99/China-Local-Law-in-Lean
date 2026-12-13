import LocalLaw.DistrictRemit

/- 仅核对节选中列出的主体、角色和事项。明列地域时另查地域。
管辖、层级、简称和适用前提由外部核实，不由分工推断其他机关的权限。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.DistrictRemit

/- 《六盘水市城市地下综合管廊管理条例》
https://flk.npc.gov.cn/detail?id=ff8081818def544c018e315d4b676ba7
原文节选
第二十二条（节选）　管廊运营维护单位负责开展管廊的日常运营维护工作。
分工和事项分别核对
-/
def check_370a73ff2613_22 : Rule :=
  ⟨"管廊运营维护单位", "", .responsible, none, "开展管廊的日常运营维护工作"⟩
theorem rule_370a73ff2613_22 (e : Evidence) :
    review check_370a73ff2613_22 e = .matched ↔ confirmed check_370a73ff2613_22 e :=
  matched_iff check_370a73ff2613_22 e
example : tests check_370a73ff2613_22 =
    [.matched, .outside, .pending, .otherOffice, .pending, .otherTask, .pending,
     .matched, .matched, .pending, .matched, .otherRole, .otherRole, .otherRole, .otherRole] := by rfl

end LocalLaw.Supplement
