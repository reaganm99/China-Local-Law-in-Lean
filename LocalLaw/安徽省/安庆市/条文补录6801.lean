import LocalLaw.DistrictRemit

/- 仅核对节选中列出的主体、角色和事项。明列地域时另查地域。
管辖、层级、简称和适用前提由外部核实，不由分工推断其他机关的权限。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.DistrictRemit

/- 《安庆市城市管理条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54ab801a08a55d0ba4fc0
原文节选
第三十三条（节选）　市城市管理主管部门主要负责城市管理执法工作的指导、监督、考核，
分工和事项分别核对
-/
def check_574d7433afa3_33 : Rule :=
  ⟨"市城市管理主管部门", "主要", .responsible, none, "城市管理执法工作的指导、监督、考核"⟩
theorem rule_574d7433afa3_33 (e : Evidence) :
    review check_574d7433afa3_33 e = .matched ↔ confirmed check_574d7433afa3_33 e :=
  matched_iff check_574d7433afa3_33 e
example : tests check_574d7433afa3_33 =
    [.matched, .outside, .pending, .otherOffice, .pending, .otherTask, .pending,
     .matched, .matched, .pending, .matched, .otherRole, .otherRole, .otherRole, .otherRole] := by rfl

end LocalLaw.Supplement
