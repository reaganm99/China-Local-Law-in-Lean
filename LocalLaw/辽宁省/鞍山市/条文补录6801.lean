import LocalLaw.DistrictRemit

/- 仅核对节选中列出的主体、角色和事项。明列地域时另查地域。
管辖、层级、简称和适用前提由外部核实，不由分工推断其他机关的权限。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.DistrictRemit

/- 《鞍山市城市房产管理条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127fa61f03b2a
原文节选
第二十二条（节选）　房产行政主管部门负责指导和监督全市各房产管理单位编制年度房屋修缮计划，
分工和事项分别核对
-/
def check_0b7d940cc60a_22 : Rule :=
  ⟨"房产行政主管部门", "", .responsible, none, "指导和监督全市各房产管理单位编制年度房屋修缮计划"⟩
theorem rule_0b7d940cc60a_22 (e : Evidence) :
    review check_0b7d940cc60a_22 e = .matched ↔ confirmed check_0b7d940cc60a_22 e :=
  matched_iff check_0b7d940cc60a_22 e
example : tests check_0b7d940cc60a_22 =
    [.matched, .outside, .pending, .otherOffice, .pending, .otherTask, .pending,
     .matched, .matched, .pending, .matched, .otherRole, .otherRole, .otherRole, .otherRole] := by rfl

/- 《鞍山市城镇绿化条例》
https://flk.npc.gov.cn/detail?id=2c90e5ba681ce0d40168833c2caf18c9
原文节选
第二十七条（节选）　城镇绿化行政主管部门组织专业队伍和城镇居民在城镇绿地内种植的树木花草，
分工和事项分别核对
-/
def check_b6151985deb4_27 : Rule :=
  ⟨"城镇绿化行政主管部门", "", .organize, none, "专业队伍和城镇居民在城镇绿地内种植的树木花草"⟩
theorem rule_b6151985deb4_27 (e : Evidence) :
    review check_b6151985deb4_27 e = .matched ↔ confirmed check_b6151985deb4_27 e :=
  matched_iff check_b6151985deb4_27 e
example : tests check_b6151985deb4_27 =
    [.matched, .outside, .pending, .otherOffice, .pending, .otherTask, .pending,
     .matched, .matched, .pending, .otherRole, .otherRole, .otherRole, .matched, .otherRole] := by rfl

end LocalLaw.Supplement
