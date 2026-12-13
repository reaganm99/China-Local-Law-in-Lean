import LocalLaw.DistrictRemit

/- 仅核对节选中列出的主体、角色和事项。明列地域时另查地域。
管辖、层级、简称和适用前提由外部核实，不由分工推断其他机关的权限。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.DistrictRemit

/- 《铜仁市红色遗址遗迹保护条例》
https://flk.npc.gov.cn/detail?id=ff8081818c24e05b018cf119c68e7df1
原文节选
第四条（节选）　村（居）民委员会协助做好红色遗址遗迹保护管理工作，
分工和事项分别核对
-/
def check_810167d00c5b_4 : Rule :=
  ⟨"村（居）民委员会", "", .assist, none, "做好红色遗址遗迹保护管理工作"⟩
theorem rule_810167d00c5b_4 (e : Evidence) :
    review check_810167d00c5b_4 e = .matched ↔ confirmed check_810167d00c5b_4 e :=
  matched_iff check_810167d00c5b_4 e
example : tests check_810167d00c5b_4 =
    [.matched, .outside, .pending, .otherOffice, .pending, .otherTask, .pending,
     .matched, .matched, .pending, .otherRole, .otherRole, .matched, .otherRole, .otherRole] := by rfl

/- 《铜仁市锦江干流大江沿岸建设管理条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54ab801a060f7b047751d
原文节选
第四条（节选）　县级人民政府负责组织实施本行政区域内大江沿岸建设管理工作，
分工和事项分别核对
-/
def check_fb2863c7aff1_4 : Rule :=
  ⟨"县级人民政府", "", .responsible, none, "组织实施本行政区域内大江沿岸建设管理工作"⟩
theorem rule_fb2863c7aff1_4 (e : Evidence) :
    review check_fb2863c7aff1_4 e = .matched ↔ confirmed check_fb2863c7aff1_4 e :=
  matched_iff check_fb2863c7aff1_4 e
example : tests check_fb2863c7aff1_4 =
    [.matched, .outside, .pending, .otherOffice, .pending, .otherTask, .pending,
     .matched, .matched, .pending, .matched, .otherRole, .otherRole, .otherRole, .otherRole] := by rfl

/- 《铜仁市锦江干流大江沿岸建设管理条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54ab801a060f7b047751d
原文节选
第六条（节选）　市人民政府自然资源主管部门负责组织编制大江沿岸建设规划，
分工和事项分别核对
-/
def check_fb2863c7aff1_6 : Rule :=
  ⟨"市人民政府自然资源主管部门", "", .responsible, none, "组织编制大江沿岸建设规划"⟩
theorem rule_fb2863c7aff1_6 (e : Evidence) :
    review check_fb2863c7aff1_6 e = .matched ↔ confirmed check_fb2863c7aff1_6 e :=
  matched_iff check_fb2863c7aff1_6 e
example : tests check_fb2863c7aff1_6 =
    [.matched, .outside, .pending, .otherOffice, .pending, .otherTask, .pending,
     .matched, .matched, .pending, .matched, .otherRole, .otherRole, .otherRole, .otherRole] := by rfl

end LocalLaw.Supplement
