import LocalLaw.DistrictRemit

/- 仅核对节选中列出的主体、角色和事项。明列地域时另查地域。
管辖、层级、简称和适用前提由外部核实，不由分工推断其他机关的权限。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.DistrictRemit

/- 《开封市城市饮用水水源保护条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54a6401a08086bb637365
原文节选
第二十六条（节选）　生态环境主管部门负责监督、检查城市饮用水水源保护措施的落实，
分工和事项分别核对
-/
def check_bf13622f74fc_26 : Rule :=
  ⟨"生态环境主管部门", "", .responsible, none, "监督、检查城市饮用水水源保护措施的落实"⟩
theorem rule_bf13622f74fc_26 (e : Evidence) :
    review check_bf13622f74fc_26 e = .matched ↔ confirmed check_bf13622f74fc_26 e :=
  matched_iff check_bf13622f74fc_26 e
example : tests check_bf13622f74fc_26 =
    [.matched, .outside, .pending, .otherOffice, .pending, .otherTask, .pending,
     .matched, .matched, .pending, .matched, .otherRole, .otherRole, .otherRole, .otherRole] := by rfl

/- 《开封市城市饮用水水源保护条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54a6401a08086bb637365
原文节选
第二十八条（节选）　水行政部门负责水资源规划和管理，
分工和事项分别核对
-/
def check_bf13622f74fc_28 : Rule :=
  ⟨"水行政部门", "", .responsible, none, "水资源规划和管理"⟩
theorem rule_bf13622f74fc_28 (e : Evidence) :
    review check_bf13622f74fc_28 e = .matched ↔ confirmed check_bf13622f74fc_28 e :=
  matched_iff check_bf13622f74fc_28 e
example : tests check_bf13622f74fc_28 =
    [.matched, .outside, .pending, .otherOffice, .pending, .otherTask, .pending,
     .matched, .matched, .pending, .matched, .otherRole, .otherRole, .otherRole, .otherRole] := by rfl

/- 《开封市城市饮用水水源保护条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54a6401a08086bb637365
原文节选
第二十九条（节选）　自然资源和规划部门负责城市饮用水水源保护区及其他饮用水水源地的规划和管理，
分工和事项分别核对
-/
def check_bf13622f74fc_29 : Rule :=
  ⟨"自然资源和规划部门", "", .responsible, none, "城市饮用水水源保护区及其他饮用水水源地的规划和管理"⟩
theorem rule_bf13622f74fc_29 (e : Evidence) :
    review check_bf13622f74fc_29 e = .matched ↔ confirmed check_bf13622f74fc_29 e :=
  matched_iff check_bf13622f74fc_29 e
example : tests check_bf13622f74fc_29 =
    [.matched, .outside, .pending, .otherOffice, .pending, .otherTask, .pending,
     .matched, .matched, .pending, .matched, .otherRole, .otherRole, .otherRole, .otherRole] := by rfl

end LocalLaw.Supplement
