import LocalLaw.DistrictRemit

/- 仅核对节选中列出的主体、角色和事项。明列地域时另查地域。
管辖、层级、简称和适用前提由外部核实，不由分工推断其他机关的权限。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.DistrictRemit

/- 《抚顺市文明行为促进条例》
https://flk.npc.gov.cn/detail?id=ff8081817d283644017d362c93a53416
原文节选
第二十四条（节选）　市精神文明建设指导委员会办事机构负责组织制定文明公约，
分工和事项分别核对
-/
def check_87b01219eacf_24 : Rule :=
  ⟨"市精神文明建设指导委员会办事机构", "", .responsible, none, "组织制定文明公约"⟩
theorem rule_87b01219eacf_24 (e : Evidence) :
    review check_87b01219eacf_24 e = .matched ↔ confirmed check_87b01219eacf_24 e :=
  matched_iff check_87b01219eacf_24 e
example : tests check_87b01219eacf_24 =
    [.matched, .outside, .pending, .otherOffice, .pending, .otherTask, .pending,
     .matched, .matched, .pending, .matched, .otherRole, .otherRole, .otherRole, .otherRole] := by rfl

/- 《抚顺市矿山地质环境保护条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127fe511c3f73
原文节选
第十九条（节选）　市地震行政主管部门负责组织本行政区域内矿震的监测、防治工作，
分工和事项分别核对
-/
def check_c77d50ab62f6_19 : Rule :=
  ⟨"市地震行政主管部门", "", .responsible, none, "组织本行政区域内矿震的监测、防治工作"⟩
theorem rule_c77d50ab62f6_19 (e : Evidence) :
    review check_c77d50ab62f6_19 e = .matched ↔ confirmed check_c77d50ab62f6_19 e :=
  matched_iff check_c77d50ab62f6_19 e
example : tests check_c77d50ab62f6_19 =
    [.matched, .outside, .pending, .otherOffice, .pending, .otherTask, .pending,
     .matched, .matched, .pending, .matched, .otherRole, .otherRole, .otherRole, .otherRole] := by rfl

end LocalLaw.Supplement
