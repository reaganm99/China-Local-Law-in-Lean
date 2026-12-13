import LocalLaw.DistrictRemit

/- 仅核对节选中列出的主体、角色和事项。明列地域时另查地域。
管辖、层级、简称和适用前提由外部核实，不由分工推断其他机关的权限。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.DistrictRemit

/- 《鹤岗市人民代表大会及其常务委员会立法条例》
https://flk.npc.gov.cn/detail?id=ff808181968021090196a361a0684b2a
原文节选
第十九条（节选）　常务委员会法制工作机构负责编制立法规划草案和立法计划草案，
分工和事项分别核对
-/
def check_b2cfa1cf6481_19 : Rule :=
  ⟨"常务委员会法制工作机构", "", .responsible, none, "编制立法规划草案和立法计划草案"⟩
theorem rule_b2cfa1cf6481_19 (e : Evidence) :
    review check_b2cfa1cf6481_19 e = .matched ↔ confirmed check_b2cfa1cf6481_19 e :=
  matched_iff check_b2cfa1cf6481_19 e
example : tests check_b2cfa1cf6481_19 =
    [.matched, .outside, .pending, .otherOffice, .pending, .otherTask, .pending,
     .matched, .matched, .pending, .matched, .otherRole, .otherRole, .otherRole, .otherRole] := by rfl

/- 《鹤岗市农村人居环境卫生管理条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54ab801a143c8a1166cda
原文节选
第十九条（节选）　村民委员会负责村内的道路清扫和维修、沟渠清理和疏通，
分工和事项分别核对
-/
def check_82cd2ca53bbc_19 : Rule :=
  ⟨"村民委员会", "", .responsible, none, "村内的道路清扫和维修、沟渠清理和疏通"⟩
theorem rule_82cd2ca53bbc_19 (e : Evidence) :
    review check_82cd2ca53bbc_19 e = .matched ↔ confirmed check_82cd2ca53bbc_19 e :=
  matched_iff check_82cd2ca53bbc_19 e
example : tests check_82cd2ca53bbc_19 =
    [.matched, .outside, .pending, .otherOffice, .pending, .otherTask, .pending,
     .matched, .matched, .pending, .matched, .otherRole, .otherRole, .otherRole, .otherRole] := by rfl

end LocalLaw.Supplement
