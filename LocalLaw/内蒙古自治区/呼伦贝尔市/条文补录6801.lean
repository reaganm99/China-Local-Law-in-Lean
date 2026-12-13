import LocalLaw.DistrictRemit

/- 仅核对节选中列出的主体、角色和事项。明列地域时另查地域。
管辖、层级、简称和适用前提由外部核实，不由分工推断其他机关的权限。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.DistrictRemit

/- 《呼伦贝尔市城市养犬管理条例》
https://flk.npc.gov.cn/detail?id=ff80808172b5fee80172bb21e8c60331
原文节选
第十条（节选）　市场监督管理部门负责对从事犬类经营活动的监督管理，
分工和事项分别核对
-/
def check_3802efd37c2e_10 : Rule :=
  ⟨"市场监督管理部门", "", .responsible, none, "对从事犬类经营活动的监督管理"⟩
theorem rule_3802efd37c2e_10 (e : Evidence) :
    review check_3802efd37c2e_10 e = .matched ↔ confirmed check_3802efd37c2e_10 e :=
  matched_iff check_3802efd37c2e_10 e
example : tests check_3802efd37c2e_10 =
    [.matched, .outside, .pending, .otherOffice, .pending, .otherTask, .pending,
     .matched, .matched, .pending, .matched, .otherRole, .otherRole, .otherRole, .otherRole] := by rfl

/- 《呼伦贝尔市海拉尔国家森林公园樟子松保护条例》
https://flk.npc.gov.cn/detail?id=ff8081818a1cb709018a45c8f2b55773
原文节选
第六条（节选）　海拉尔国家森林公园管理机构负责具体实施樟子松及其生存环境保护和管理工作，
分工和事项分别核对
-/
def check_4df1c9f4b6f0_6 : Rule :=
  ⟨"海拉尔国家森林公园管理机构", "", .responsible, none, "具体实施樟子松及其生存环境保护和管理工作"⟩
theorem rule_4df1c9f4b6f0_6 (e : Evidence) :
    review check_4df1c9f4b6f0_6 e = .matched ↔ confirmed check_4df1c9f4b6f0_6 e :=
  matched_iff check_4df1c9f4b6f0_6 e
example : tests check_4df1c9f4b6f0_6 =
    [.matched, .outside, .pending, .otherOffice, .pending, .otherTask, .pending,
     .matched, .matched, .pending, .matched, .otherRole, .otherRole, .otherRole, .otherRole] := by rfl

end LocalLaw.Supplement
