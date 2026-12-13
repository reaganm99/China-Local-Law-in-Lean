import LocalLaw.DistrictRemit

/- 仅核对节选中列出的主体、角色和事项。明列地域时另查地域。
管辖、层级、简称和适用前提由外部核实，不由分工推断其他机关的权限。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.DistrictRemit

/- 《南宁市清真食品管理条例》
https://flk.npc.gov.cn/detail?id=ff8081817b9fa4e9017baef7ce59231d
原文节选
第四条（节选）　市民族事务行政主管部门负责组织实施本条例。
分工和事项分别核对
-/
def check_5663b490f8fb_4 : Rule :=
  ⟨"市民族事务行政主管部门", "", .responsible, none, "组织实施本条例"⟩
theorem rule_5663b490f8fb_4 (e : Evidence) :
    review check_5663b490f8fb_4 e = .matched ↔ confirmed check_5663b490f8fb_4 e :=
  matched_iff check_5663b490f8fb_4 e
example : tests check_5663b490f8fb_4 =
    [.matched, .outside, .pending, .otherOffice, .pending, .otherTask, .pending,
     .matched, .matched, .pending, .matched, .otherRole, .otherRole, .otherRole, .otherRole] := by rfl

/- 《南宁市生活垃圾分类管理条例》
https://flk.npc.gov.cn/detail?id=ff808081749157b2017499abbff30357
原文节选
第八条（节选）　村（居）民委员会负责组织、指导和督促本村（社区）内的单位和个人依法开展生活垃圾分类投放工作，
分工和事项分别核对
-/
def check_6a263c1c4962_8 : Rule :=
  ⟨"村（居）民委员会", "", .responsible, none, "组织、指导和督促本村（社区）内的单位和个人依法开展生活垃圾分类投放工作"⟩
theorem rule_6a263c1c4962_8 (e : Evidence) :
    review check_6a263c1c4962_8 e = .matched ↔ confirmed check_6a263c1c4962_8 e :=
  matched_iff check_6a263c1c4962_8 e
example : tests check_6a263c1c4962_8 =
    [.matched, .outside, .pending, .otherOffice, .pending, .otherTask, .pending,
     .matched, .matched, .pending, .matched, .otherRole, .otherRole, .otherRole, .otherRole] := by rfl

end LocalLaw.Supplement
