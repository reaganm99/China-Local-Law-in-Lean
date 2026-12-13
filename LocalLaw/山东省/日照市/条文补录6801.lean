import LocalLaw.DistrictRemit

/- 仅核对节选中列出的主体、角色和事项。明列地域时另查地域。
管辖、层级、简称和适用前提由外部核实，不由分工推断其他机关的权限。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.DistrictRemit

/- 《日照市大气污染防治条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54ab801a0240e180d5fea
原文节选
第十条（节选）　市生态环境部门负责组织大气环境质量监测和大气污染源监督监测，
分工和事项分别核对
-/
def check_0246cfbb068a_10 : Rule :=
  ⟨"市生态环境部门", "", .responsible, none, "组织大气环境质量监测和大气污染源监督监测"⟩
theorem rule_0246cfbb068a_10 (e : Evidence) :
    review check_0246cfbb068a_10 e = .matched ↔ confirmed check_0246cfbb068a_10 e :=
  matched_iff check_0246cfbb068a_10 e
example : tests check_0246cfbb068a_10 =
    [.matched, .outside, .pending, .otherOffice, .pending, .otherTask, .pending,
     .matched, .matched, .pending, .matched, .otherRole, .otherRole, .otherRole, .otherRole] := by rfl

end LocalLaw.Supplement
