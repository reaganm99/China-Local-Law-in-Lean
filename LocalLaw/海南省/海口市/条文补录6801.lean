import LocalLaw.DistrictRemit

/- 仅核对节选中列出的主体、角色和事项。明列地域时另查地域。
管辖、层级、简称和适用前提由外部核实，不由分工推断其他机关的权限。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.DistrictRemit

/- 《海口市房屋租赁管理条例》
https://flk.npc.gov.cn/detail?id=ff808181844230ec018489fe6ebb76eb
原文节选
第二十三条（节选）　居（村）民委员会协助区房屋行政管理部门采集和更新房屋租赁信息，
分工和事项分别核对
-/
def check_817aa7a2d896_23 : Rule :=
  ⟨"居（村）民委员会", "", .assist, none, "区房屋行政管理部门采集和更新房屋租赁信息"⟩
theorem rule_817aa7a2d896_23 (e : Evidence) :
    review check_817aa7a2d896_23 e = .matched ↔ confirmed check_817aa7a2d896_23 e :=
  matched_iff check_817aa7a2d896_23 e
example : tests check_817aa7a2d896_23 =
    [.matched, .outside, .pending, .otherOffice, .pending, .otherTask, .pending,
     .matched, .matched, .pending, .otherRole, .otherRole, .matched, .otherRole, .otherRole] := by rfl

end LocalLaw.Supplement
