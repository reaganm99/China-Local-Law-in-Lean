import LocalLaw.DistrictRemit

/- 仅核对节选中列出的主体、角色和事项。明列地域时另查地域。
管辖、层级、简称和适用前提由外部核实，不由分工推断其他机关的权限。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.DistrictRemit

/- 《嘉峪关市养犬管理条例》
https://flk.npc.gov.cn/detail?id=ff80818179b2ae250179d60d9cfe2d41
原文节选
第十条（节选）　市场监督管理部门负责犬只经营者的登记注册，
分工和事项分别核对
-/
def check_16ad97ea7912_10 : Rule :=
  ⟨"市场监督管理部门", "", .responsible, none, "犬只经营者的登记注册"⟩
theorem rule_16ad97ea7912_10 (e : Evidence) :
    review check_16ad97ea7912_10 e = .matched ↔ confirmed check_16ad97ea7912_10 e :=
  matched_iff check_16ad97ea7912_10 e
example : tests check_16ad97ea7912_10 =
    [.matched, .outside, .pending, .otherOffice, .pending, .otherTask, .pending,
     .matched, .matched, .pending, .matched, .otherRole, .otherRole, .otherRole, .otherRole] := by rfl

end LocalLaw.Supplement
