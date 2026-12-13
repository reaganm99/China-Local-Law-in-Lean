import LocalLaw.DistrictRemit

/- 仅核对节选中列出的主体、角色和事项。明列地域时另查地域。
管辖、层级、简称和适用前提由外部核实，不由分工推断其他机关的权限。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.DistrictRemit

/- 《杭州市公共汽车客运管理条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127ecbb722c79
原文节选
第四条（节选）　市交通运输主管部门主管本市公共汽车客运管理工作，
分工和事项分别核对
-/
def check_817154cf3755_4 : Rule :=
  ⟨"市交通运输主管部门", "", .inCharge, none, "本市公共汽车客运管理工作"⟩
theorem rule_817154cf3755_4 (e : Evidence) :
    review check_817154cf3755_4 e = .matched ↔ confirmed check_817154cf3755_4 e :=
  matched_iff check_817154cf3755_4 e
example : tests check_817154cf3755_4 =
    [.matched, .outside, .pending, .otherOffice, .pending, .otherTask, .pending,
     .matched, .matched, .pending, .otherRole, .matched, .otherRole, .otherRole, .otherRole] := by rfl

end LocalLaw.Supplement
