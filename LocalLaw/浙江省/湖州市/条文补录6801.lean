import LocalLaw.DistrictRemit

/- 仅核对节选中列出的主体、角色和事项。明列地域时另查地域。
管辖、层级、简称和适用前提由外部核实，不由分工推断其他机关的权限。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.DistrictRemit

/- 《湖州市生态文明典范城市建设促进条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff541ea01a06b294fc64177
原文节选
第四条（节选）　市生态文明典范城市建设议事协调机制的办事机构，具体负责指导、协调、监督等工作。
分工和事项分别核对
-/
def check_8e345b48dcf6_4 : Rule :=
  ⟨"市生态文明典范城市建设议事协调机制的办事机构", "具体", .responsible, none, "指导、协调、监督等工作"⟩
theorem rule_8e345b48dcf6_4 (e : Evidence) :
    review check_8e345b48dcf6_4 e = .matched ↔ confirmed check_8e345b48dcf6_4 e :=
  matched_iff check_8e345b48dcf6_4 e
example : tests check_8e345b48dcf6_4 =
    [.matched, .outside, .pending, .otherOffice, .pending, .otherTask, .pending,
     .matched, .matched, .pending, .matched, .otherRole, .otherRole, .otherRole, .otherRole] := by rfl

/- 《湖州市美丽乡村建设条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff541ea01a06b29210f416b
原文节选
第二十三条（节选）　村民委员会负责公共卫生厕所的日常检查、维修、保洁，
分工和事项分别核对
-/
def check_bc287a6484ac_23 : Rule :=
  ⟨"村民委员会", "", .responsible, none, "公共卫生厕所的日常检查、维修、保洁"⟩
theorem rule_bc287a6484ac_23 (e : Evidence) :
    review check_bc287a6484ac_23 e = .matched ↔ confirmed check_bc287a6484ac_23 e :=
  matched_iff check_bc287a6484ac_23 e
example : tests check_bc287a6484ac_23 =
    [.matched, .outside, .pending, .otherOffice, .pending, .otherTask, .pending,
     .matched, .matched, .pending, .matched, .otherRole, .otherRole, .otherRole, .otherRole] := by rfl

/- 《湖州市青年入乡发展促进条例》
https://flk.npc.gov.cn/detail?id=ff8081819dba1254019dcdf37c322ebe
原文节选
第四条（节选）　人才工作综合主管部门具体负责青年入乡发展促进工作的指导、协调、监督。
分工和事项分别核对
-/
def check_ffaaabdffade_4 : Rule :=
  ⟨"人才工作综合主管部门", "具体", .responsible, none, "青年入乡发展促进工作的指导、协调、监督"⟩
theorem rule_ffaaabdffade_4 (e : Evidence) :
    review check_ffaaabdffade_4 e = .matched ↔ confirmed check_ffaaabdffade_4 e :=
  matched_iff check_ffaaabdffade_4 e
example : tests check_ffaaabdffade_4 =
    [.matched, .outside, .pending, .otherOffice, .pending, .otherTask, .pending,
     .matched, .matched, .pending, .matched, .otherRole, .otherRole, .otherRole, .otherRole] := by rfl

end LocalLaw.Supplement
