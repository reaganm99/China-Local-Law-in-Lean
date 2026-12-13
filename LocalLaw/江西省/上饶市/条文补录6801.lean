import LocalLaw.DistrictRemit

/- 仅核对节选中列出的主体、角色和事项。明列地域时另查地域。
管辖、层级、简称和适用前提由外部核实，不由分工推断其他机关的权限。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.DistrictRemit

/- 《上饶市住宅物业管理条例》
https://flk.npc.gov.cn/detail?id=ff80818190735063019102dbc3d15caa
原文节选
第七十一条（节选）　居（村）民委员会协助街道办事处、乡镇人民政府履行相关职责，
分工和事项分别核对
-/
def check_59faf37ad97a_71 : Rule :=
  ⟨"居（村）民委员会", "", .assist, none, "街道办事处、乡镇人民政府履行相关职责"⟩
theorem rule_59faf37ad97a_71 (e : Evidence) :
    review check_59faf37ad97a_71 e = .matched ↔ confirmed check_59faf37ad97a_71 e :=
  matched_iff check_59faf37ad97a_71 e
example : tests check_59faf37ad97a_71 =
    [.matched, .outside, .pending, .otherOffice, .pending, .otherTask, .pending,
     .matched, .matched, .pending, .otherRole, .otherRole, .matched, .otherRole, .otherRole] := by rfl

end LocalLaw.Supplement
