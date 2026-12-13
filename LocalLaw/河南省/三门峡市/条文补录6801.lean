import LocalLaw.DistrictRemit

/- 仅核对节选中列出的主体、角色和事项。明列地域时另查地域。
管辖、层级、简称和适用前提由外部核实，不由分工推断其他机关的权限。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.DistrictRemit

/- 《三门峡市大气污染防治条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff541ea01a0804ee9fb1ac5
原文节选
第二十九条（节选）　施工单位负责施工现场的扬尘防治工作，
分工和事项分别核对
-/
def check_6706978b09b5_29 : Rule :=
  ⟨"施工单位", "", .responsible, none, "施工现场的扬尘防治工作"⟩
theorem rule_6706978b09b5_29 (e : Evidence) :
    review check_6706978b09b5_29 e = .matched ↔ confirmed check_6706978b09b5_29 e :=
  matched_iff check_6706978b09b5_29 e
example : tests check_6706978b09b5_29 =
    [.matched, .outside, .pending, .otherOffice, .pending, .otherTask, .pending,
     .matched, .matched, .pending, .matched, .otherRole, .otherRole, .otherRole, .otherRole] := by rfl

/- 《三门峡市红色资源保护利用条例》
https://flk.npc.gov.cn/detail?id=ff808181842c261c0184ec4d1d3f5a5f
原文节选
第六条（节选）　联席会议负责统筹、指导、协调、推动红色资源保护利用工作，
分工和事项分别核对
-/
def check_481235dcac19_6 : Rule :=
  ⟨"联席会议", "", .responsible, none, "统筹、指导、协调、推动红色资源保护利用工作"⟩
theorem rule_481235dcac19_6 (e : Evidence) :
    review check_481235dcac19_6 e = .matched ↔ confirmed check_481235dcac19_6 e :=
  matched_iff check_481235dcac19_6 e
example : tests check_481235dcac19_6 =
    [.matched, .outside, .pending, .otherOffice, .pending, .otherTask, .pending,
     .matched, .matched, .pending, .matched, .otherRole, .otherRole, .otherRole, .otherRole] := by rfl

end LocalLaw.Supplement
