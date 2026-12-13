import LocalLaw.DistrictRemit

/- 仅核对节选中列出的主体、角色和事项。明列地域时另查地域。
管辖、层级、简称和适用前提由外部核实，不由分工推断其他机关的权限。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.DistrictRemit

/- 《陕西省实施《中华人民共和国渔业法》办法》
https://flk.npc.gov.cn/detail?id=ff8081818e750aac018eb676a65a487c
原文节选
第三条（节选）　省渔业行政主管部门主管全省的渔业工作；
分工和明示地域核对
-/
def check_94e5dbdee1f6_3 : Rule :=
  ⟨"省渔业行政主管部门", "", .inCharge, (some "全省的"), "渔业工作"⟩
theorem rule_94e5dbdee1f6_3 (e : Evidence) :
    review check_94e5dbdee1f6_3 e = .matched ↔ confirmed check_94e5dbdee1f6_3 e :=
  matched_iff check_94e5dbdee1f6_3 e
example : tests check_94e5dbdee1f6_3 =
    [.matched, .outside, .pending, .otherOffice, .pending, .otherTask, .pending,
     .outsideArea, .pending, .pending, .otherRole, .matched, .otherRole, .otherRole, .otherRole] := by rfl

end LocalLaw.Supplement
