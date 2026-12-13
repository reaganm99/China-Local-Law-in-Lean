import LocalLaw.DistrictRemit

/- 仅核对节选中列出的主体、角色和事项。明列地域时另查地域。
管辖、层级、简称和适用前提由外部核实，不由分工推断其他机关的权限。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.DistrictRemit

/- 《周口市城市市容和环境卫生管理条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54ab801a06f7964c347d7
原文节选
第十三条（节选）　城市市容环境卫生行政主管部门组织实施城市市容和环境卫生责任区和责任人管理制度，
分工和事项分别核对
-/
def check_36b59f62c8a6_13 : Rule :=
  ⟨"城市市容环境卫生行政主管部门", "", .organize, none, "实施城市市容和环境卫生责任区和责任人管理制度"⟩
theorem rule_36b59f62c8a6_13 (e : Evidence) :
    review check_36b59f62c8a6_13 e = .matched ↔ confirmed check_36b59f62c8a6_13 e :=
  matched_iff check_36b59f62c8a6_13 e
example : tests check_36b59f62c8a6_13 =
    [.matched, .outside, .pending, .otherOffice, .pending, .otherTask, .pending,
     .matched, .matched, .pending, .otherRole, .otherRole, .otherRole, .matched, .otherRole] := by rfl

end LocalLaw.Supplement
