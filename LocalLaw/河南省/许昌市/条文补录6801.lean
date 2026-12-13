import LocalLaw.DistrictRemit

/- 仅核对节选中列出的主体、角色和事项。明列地域时另查地域。
管辖、层级、简称和适用前提由外部核实，不由分工推断其他机关的权限。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.DistrictRemit

/- 《许昌市城市市容和环境卫生管理条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54a6401a06f5c6d142473
原文节选
第十二条（节选）　市容环境卫生行政主管部门组织实施市容和环境卫生责任区管理制度，
分工和事项分别核对
-/
def check_9835f3a0e0aa_12 : Rule :=
  ⟨"市容环境卫生行政主管部门", "", .organize, none, "实施市容和环境卫生责任区管理制度"⟩
theorem rule_9835f3a0e0aa_12 (e : Evidence) :
    review check_9835f3a0e0aa_12 e = .matched ↔ confirmed check_9835f3a0e0aa_12 e :=
  matched_iff check_9835f3a0e0aa_12 e
example : tests check_9835f3a0e0aa_12 =
    [.matched, .outside, .pending, .otherOffice, .pending, .otherTask, .pending,
     .matched, .matched, .pending, .otherRole, .otherRole, .otherRole, .matched, .otherRole] := by rfl

end LocalLaw.Supplement
