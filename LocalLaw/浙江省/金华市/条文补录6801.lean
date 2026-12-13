import LocalLaw.DistrictRemit

/- 仅核对节选中列出的主体、角色和事项。明列地域时另查地域。
管辖、层级、简称和适用前提由外部核实，不由分工推断其他机关的权限。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.DistrictRemit

/- 《金华市物业管理条例》
https://flk.npc.gov.cn/detail?id=ff8081819dba0be4019dce1ec9e4390f
原文节选
第六条（节选）　居（村）民委员会负责指导业主大会和业主委员会依法履行职责，
分工和事项分别核对
-/
def check_9d30557dfcb1_6 : Rule :=
  ⟨"居（村）民委员会", "", .responsible, none, "指导业主大会和业主委员会依法履行职责"⟩
theorem rule_9d30557dfcb1_6 (e : Evidence) :
    review check_9d30557dfcb1_6 e = .matched ↔ confirmed check_9d30557dfcb1_6 e :=
  matched_iff check_9d30557dfcb1_6 e
example : tests check_9d30557dfcb1_6 =
    [.matched, .outside, .pending, .otherOffice, .pending, .otherTask, .pending,
     .matched, .matched, .pending, .matched, .otherRole, .otherRole, .otherRole, .otherRole] := by rfl

end LocalLaw.Supplement
