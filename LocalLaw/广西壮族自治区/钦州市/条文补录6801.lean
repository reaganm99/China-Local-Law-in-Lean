import LocalLaw.DistrictRemit

/- 仅核对节选中列出的主体、角色和事项。明列地域时另查地域。
管辖、层级、简称和适用前提由外部核实，不由分工推断其他机关的权限。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.DistrictRemit

/- 《钦州市历史文化街区保护条例》
https://flk.npc.gov.cn/detail?id=ff8080816eb1afb8016eb6daaa1d4c64
原文节选
第五条（节选）　市人民政府负责历史文化街区的保护和监督管理工作，
分工和事项分别核对
-/
def check_c2d1111a3d47_5 : Rule :=
  ⟨"市人民政府", "", .responsible, none, "历史文化街区的保护和监督管理工作"⟩
theorem rule_c2d1111a3d47_5 (e : Evidence) :
    review check_c2d1111a3d47_5 e = .matched ↔ confirmed check_c2d1111a3d47_5 e :=
  matched_iff check_c2d1111a3d47_5 e
example : tests check_c2d1111a3d47_5 =
    [.matched, .outside, .pending, .otherOffice, .pending, .otherTask, .pending,
     .matched, .matched, .pending, .matched, .otherRole, .otherRole, .otherRole, .otherRole] := by rfl

/- 《钦州市立法条例》
https://flk.npc.gov.cn/detail?id=ff8081819dba0be4019dbdb700850c5b
原文节选
第九条（节选）　常务委员会法制工作机构负责编制立法规划和拟订立法计划的具体工作，
分工和事项分别核对
-/
def check_43791976b6d3_9 : Rule :=
  ⟨"常务委员会法制工作机构", "", .responsible, none, "编制立法规划和拟订立法计划的具体工作"⟩
theorem rule_43791976b6d3_9 (e : Evidence) :
    review check_43791976b6d3_9 e = .matched ↔ confirmed check_43791976b6d3_9 e :=
  matched_iff check_43791976b6d3_9 e
example : tests check_43791976b6d3_9 =
    [.matched, .outside, .pending, .otherOffice, .pending, .otherTask, .pending,
     .matched, .matched, .pending, .matched, .otherRole, .otherRole, .otherRole, .otherRole] := by rfl

/- 《钦州市绩效管理条例》
https://flk.npc.gov.cn/detail?id=ff8081818c24da9e018c475dd18c0d2e
原文节选
第六条（节选）　责任单位负责本单位绩效管理工作，
分工和事项分别核对
-/
def check_92d9d18e5196_6 : Rule :=
  ⟨"责任单位", "", .responsible, none, "本单位绩效管理工作"⟩
theorem rule_92d9d18e5196_6 (e : Evidence) :
    review check_92d9d18e5196_6 e = .matched ↔ confirmed check_92d9d18e5196_6 e :=
  matched_iff check_92d9d18e5196_6 e
example : tests check_92d9d18e5196_6 =
    [.matched, .outside, .pending, .otherOffice, .pending, .otherTask, .pending,
     .matched, .matched, .pending, .matched, .otherRole, .otherRole, .otherRole, .otherRole] := by rfl

end LocalLaw.Supplement
