import LocalLaw.DistrictRemit

/- 仅核对节选中列出的主体、角色和事项。明列地域时另查地域。
管辖、层级、简称和适用前提由外部核实，不由分工推断其他机关的权限。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.DistrictRemit

/- 《牡丹江市城市绿化条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54ab801a1438f633868e2
原文节选
第五条（节选）　市城市绿化行政主管部门主管本市中心城区的城市绿化工作。
分工和事项分别核对
-/
def check_cbc12a4c2d66_5 : Rule :=
  ⟨"市城市绿化行政主管部门", "", .inCharge, none, "本市中心城区的城市绿化工作"⟩
theorem rule_cbc12a4c2d66_5 (e : Evidence) :
    review check_cbc12a4c2d66_5 e = .matched ↔ confirmed check_cbc12a4c2d66_5 e :=
  matched_iff check_cbc12a4c2d66_5 e
example : tests check_cbc12a4c2d66_5 =
    [.matched, .outside, .pending, .otherOffice, .pending, .otherTask, .pending,
     .matched, .matched, .pending, .otherRole, .matched, .otherRole, .otherRole, .otherRole] := by rfl

end LocalLaw.Supplement
