import LocalLaw.DistrictRemit

/- 仅核对节选中列出的主体、角色和事项。明列地域时另查地域。
管辖、层级、简称和适用前提由外部核实，不由分工推断其他机关的权限。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.DistrictRemit

/- 《长沙市农村村民住宅建设管理条例》
https://flk.npc.gov.cn/detail?id=ff80808176f4df370176f97348ae045a
原文节选
第七条（节选）　村民委员会协助乡镇人民政府做好村民住宅建设审批、监督及执法等工作；
分工和事项分别核对
-/
def check_3b7e8ad42dc8_7 : Rule :=
  ⟨"村民委员会", "", .assist, none, "乡镇人民政府做好村民住宅建设审批、监督及执法等工作"⟩
theorem rule_3b7e8ad42dc8_7 (e : Evidence) :
    review check_3b7e8ad42dc8_7 e = .matched ↔ confirmed check_3b7e8ad42dc8_7 e :=
  matched_iff check_3b7e8ad42dc8_7 e
example : tests check_3b7e8ad42dc8_7 =
    [.matched, .outside, .pending, .otherOffice, .pending, .otherTask, .pending,
     .matched, .matched, .pending, .otherRole, .otherRole, .matched, .otherRole, .otherRole] := by rfl

/- 《长沙市沩山风景名胜区条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff541ea01a0a44eb5536d15
原文节选
第四条（节选）　宁乡市人民政府负责组织实施本条例。
分工和事项分别核对
-/
def check_169b04385274_4 : Rule :=
  ⟨"宁乡市人民政府", "", .responsible, none, "组织实施本条例"⟩
theorem rule_169b04385274_4 (e : Evidence) :
    review check_169b04385274_4 e = .matched ↔ confirmed check_169b04385274_4 e :=
  matched_iff check_169b04385274_4 e
example : tests check_169b04385274_4 =
    [.matched, .outside, .pending, .otherOffice, .pending, .otherTask, .pending,
     .matched, .matched, .pending, .matched, .otherRole, .otherRole, .otherRole, .otherRole] := by rfl

end LocalLaw.Supplement
