import LocalLaw.DistrictRemit

/- 仅核对节选中列出的主体、角色和事项。明列地域时另查地域。
管辖、层级、简称和适用前提由外部核实，不由分工推断其他机关的权限。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.DistrictRemit

/- 《衡水市生态环境教育促进条例》
https://flk.npc.gov.cn/detail?id=ff80808172b5fee80172d9ff9efc100f
原文节选
第十条（节选）　教育行政主管部门负责指导中小学校和幼儿园开展生态环境教育工作，
分工和事项分别核对
-/
def check_64c2593cbcf4_10 : Rule :=
  ⟨"教育行政主管部门", "", .responsible, none, "指导中小学校和幼儿园开展生态环境教育工作"⟩
theorem rule_64c2593cbcf4_10 (e : Evidence) :
    review check_64c2593cbcf4_10 e = .matched ↔ confirmed check_64c2593cbcf4_10 e :=
  matched_iff check_64c2593cbcf4_10 e
example : tests check_64c2593cbcf4_10 =
    [.matched, .outside, .pending, .otherOffice, .pending, .otherTask, .pending,
     .matched, .matched, .pending, .matched, .otherRole, .otherRole, .otherRole, .otherRole] := by rfl

end LocalLaw.Supplement
