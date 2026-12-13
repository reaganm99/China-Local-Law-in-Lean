import LocalLaw.DistrictRemit

/- 仅核对节选中列出的主体、角色和事项。明列地域时另查地域。
管辖、层级、简称和适用前提由外部核实，不由分工推断其他机关的权限。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.DistrictRemit

/- 《银川市市政设施管理条例》
https://flk.npc.gov.cn/detail?id=ff8081817c636282017c6d5dc2ca4af6
原文节选
第三十条（节选）　进入城市综合管廊的地下管线权属单位负责所属入廊管线的设施维护和日常管理。
分工和事项分别核对
-/
def check_bf4c1a855f11_30 : Rule :=
  ⟨"进入城市综合管廊的地下管线权属单位", "", .responsible, none, "所属入廊管线的设施维护和日常管理"⟩
theorem rule_bf4c1a855f11_30 (e : Evidence) :
    review check_bf4c1a855f11_30 e = .matched ↔ confirmed check_bf4c1a855f11_30 e :=
  matched_iff check_bf4c1a855f11_30 e
example : tests check_bf4c1a855f11_30 =
    [.matched, .outside, .pending, .otherOffice, .pending, .otherTask, .pending,
     .matched, .matched, .pending, .matched, .otherRole, .otherRole, .otherRole, .otherRole] := by rfl

end LocalLaw.Supplement
