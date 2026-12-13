import LocalLaw.DistrictRemit

/- 仅核对节选中列出的主体、角色和事项。明列地域时另查地域。
管辖、层级、简称和适用前提由外部核实，不由分工推断其他机关的权限。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.DistrictRemit

/- 《红河哈尼族彝族自治州人民代表大会及其常务委员会立法条例》
https://flk.npc.gov.cn/detail?id=ff808181927f127601965af428887d5b
原文节选
第十一条（节选）　法制工作委员会负责编制地方性法规立法规划，
分工和事项分别核对
-/
def check_9610556b394a_11 : Rule :=
  ⟨"法制工作委员会", "", .responsible, none, "编制地方性法规立法规划"⟩
theorem rule_9610556b394a_11 (e : Evidence) :
    review check_9610556b394a_11 e = .matched ↔ confirmed check_9610556b394a_11 e :=
  matched_iff check_9610556b394a_11 e
example : tests check_9610556b394a_11 =
    [.matched, .outside, .pending, .otherOffice, .pending, .otherTask, .pending,
     .matched, .matched, .pending, .matched, .otherRole, .otherRole, .otherRole, .otherRole] := by rfl

end LocalLaw.Supplement
