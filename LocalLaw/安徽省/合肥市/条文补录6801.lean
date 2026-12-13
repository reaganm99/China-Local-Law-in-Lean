import LocalLaw.DistrictRemit

/- 仅核对节选中列出的主体、角色和事项。明列地域时另查地域。
管辖、层级、简称和适用前提由外部核实，不由分工推断其他机关的权限。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.DistrictRemit

/- 《合肥市市直机关公务员转任办法》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127dce3f81bab
原文节选
第六条（节选）　市公务员主管部门负责公务员转任的组织实施和指导、监督工作，
分工和事项分别核对
-/
def check_0f53aeecd945_6 : Rule :=
  ⟨"市公务员主管部门", "", .responsible, none, "公务员转任的组织实施和指导、监督工作"⟩
theorem rule_0f53aeecd945_6 (e : Evidence) :
    review check_0f53aeecd945_6 e = .matched ↔ confirmed check_0f53aeecd945_6 e :=
  matched_iff check_0f53aeecd945_6 e
example : tests check_0f53aeecd945_6 =
    [.matched, .outside, .pending, .otherOffice, .pending, .otherTask, .pending,
     .matched, .matched, .pending, .matched, .otherRole, .otherRole, .otherRole, .otherRole] := by rfl

/- 《合肥市控制义务教育阶段学生非正常辍学的规定》
https://flk.npc.gov.cn/detail?id=ff8080816ecb2302016ecfd21cb412ac
原文节选
第八条（节选）　教育行政主管部门负责做好控制学生非正常辍学的管理工作，
分工和事项分别核对
-/
def check_0ae5cfdd4786_8 : Rule :=
  ⟨"教育行政主管部门", "", .responsible, none, "做好控制学生非正常辍学的管理工作"⟩
theorem rule_0ae5cfdd4786_8 (e : Evidence) :
    review check_0ae5cfdd4786_8 e = .matched ↔ confirmed check_0ae5cfdd4786_8 e :=
  matched_iff check_0ae5cfdd4786_8 e
example : tests check_0ae5cfdd4786_8 =
    [.matched, .outside, .pending, .otherOffice, .pending, .otherTask, .pending,
     .matched, .matched, .pending, .matched, .otherRole, .otherRole, .otherRole, .otherRole] := by rfl

end LocalLaw.Supplement
