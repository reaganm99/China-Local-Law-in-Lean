import LocalLaw.DistrictRemit

/- 仅核对节选中列出的主体、角色和事项。明列地域时另查地域。
管辖、层级、简称和适用前提由外部核实，不由分工推断其他机关的权限。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.DistrictRemit

/- 《濮阳市大气污染防治条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54ab801a08e32a10b6541
原文节选
第三十三条（节选）　施工单位具体负责施工现场的扬尘防治工作。
分工和事项分别核对
-/
def check_2a5cc839d0b2_33 : Rule :=
  ⟨"施工单位", "具体", .responsible, none, "施工现场的扬尘防治工作"⟩
theorem rule_2a5cc839d0b2_33 (e : Evidence) :
    review check_2a5cc839d0b2_33 e = .matched ↔ confirmed check_2a5cc839d0b2_33 e :=
  matched_iff check_2a5cc839d0b2_33 e
example : tests check_2a5cc839d0b2_33 =
    [.matched, .outside, .pending, .otherOffice, .pending, .otherTask, .pending,
     .matched, .matched, .pending, .matched, .otherRole, .otherRole, .otherRole, .otherRole] := by rfl

end LocalLaw.Supplement
