import LocalLaw.DistrictRemit

/- 仅核对节选中列出的主体、角色和事项。明列地域时另查地域。
管辖、层级、简称和适用前提由外部核实，不由分工推断其他机关的权限。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.DistrictRemit

/- 《肇庆市农村人居环境治理条例》
https://flk.npc.gov.cn/detail?id=ff80818199e72aa4019a7604ab9f1027
原文节选
第二十一条（节选）　村民委员会负责本村范围内生活垃圾的清扫、分类、投放，
分工和事项分别核对
-/
def check_2049b3595901_21 : Rule :=
  ⟨"村民委员会", "", .responsible, none, "本村范围内生活垃圾的清扫、分类、投放"⟩
theorem rule_2049b3595901_21 (e : Evidence) :
    review check_2049b3595901_21 e = .matched ↔ confirmed check_2049b3595901_21 e :=
  matched_iff check_2049b3595901_21 e
example : tests check_2049b3595901_21 =
    [.matched, .outside, .pending, .otherOffice, .pending, .otherTask, .pending,
     .matched, .matched, .pending, .matched, .otherRole, .otherRole, .otherRole, .otherRole] := by rfl

end LocalLaw.Supplement
