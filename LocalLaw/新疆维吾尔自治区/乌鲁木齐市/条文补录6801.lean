import LocalLaw.DistrictRemit

/- 仅核对节选中列出的主体、角色和事项。明列地域时另查地域。
管辖、层级、简称和适用前提由外部核实，不由分工推断其他机关的权限。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.DistrictRemit

/- 《乌鲁木齐市城市节约用水管理条例》
https://flk.npc.gov.cn/detail?id=ff8080816f21a161016f2227791c026b
原文节选
第三条（节选）　市人民政府节约用水行政管理部门主管本市城市节约用水工作。
分工和事项分别核对
-/
def check_e2be91c522d3_3 : Rule :=
  ⟨"市人民政府节约用水行政管理部门", "", .inCharge, none, "本市城市节约用水工作"⟩
theorem rule_e2be91c522d3_3 (e : Evidence) :
    review check_e2be91c522d3_3 e = .matched ↔ confirmed check_e2be91c522d3_3 e :=
  matched_iff check_e2be91c522d3_3 e
example : tests check_e2be91c522d3_3 =
    [.matched, .outside, .pending, .otherOffice, .pending, .otherTask, .pending,
     .matched, .matched, .pending, .otherRole, .matched, .otherRole, .otherRole, .otherRole] := by rfl

end LocalLaw.Supplement
