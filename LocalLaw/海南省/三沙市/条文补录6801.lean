import LocalLaw.DistrictRemit

/- 仅核对节选中列出的主体、角色和事项。明列地域时另查地域。
管辖、层级、简称和适用前提由外部核实，不由分工推断其他机关的权限。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.DistrictRemit

/- 《三沙市人民代表大会常务委员会人事任免规定》
https://flk.npc.gov.cn/detail?id=ff8081818d736ac1018dbb52c4097ab9
原文节选
第十二条（节选）　市人大常委会人事任免工作机构负责对拟任命的人员进行法律知识测验，
分工和事项分别核对
-/
def check_6d38f7a3b3a0_12 : Rule :=
  ⟨"市人大常委会人事任免工作机构", "", .responsible, none, "对拟任命的人员进行法律知识测验"⟩
theorem rule_6d38f7a3b3a0_12 (e : Evidence) :
    review check_6d38f7a3b3a0_12 e = .matched ↔ confirmed check_6d38f7a3b3a0_12 e :=
  matched_iff check_6d38f7a3b3a0_12 e
example : tests check_6d38f7a3b3a0_12 =
    [.matched, .outside, .pending, .otherOffice, .pending, .otherTask, .pending,
     .matched, .matched, .pending, .matched, .otherRole, .otherRole, .otherRole, .otherRole] := by rfl

end LocalLaw.Supplement
