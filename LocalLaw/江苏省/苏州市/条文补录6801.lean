import LocalLaw.DistrictRemit

/- 仅核对节选中列出的主体、角色和事项。明列地域时另查地域。
管辖、层级、简称和适用前提由外部核实，不由分工推断其他机关的权限。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.DistrictRemit

/- 《苏州市古城墙保护条例》
https://flk.npc.gov.cn/detail?id=2c90e5ba617a3f5b01618cdc58f30310
原文节选
第六条（节选）　姑苏区人民政府具体负责苏州历史城区内古城墙的保护管理工作。
分工和事项分别核对
-/
def check_1c723a84d3c9_6 : Rule :=
  ⟨"姑苏区人民政府", "具体", .responsible, none, "苏州历史城区内古城墙的保护管理工作"⟩
theorem rule_1c723a84d3c9_6 (e : Evidence) :
    review check_1c723a84d3c9_6 e = .matched ↔ confirmed check_1c723a84d3c9_6 e :=
  matched_iff check_1c723a84d3c9_6 e
example : tests check_1c723a84d3c9_6 =
    [.matched, .outside, .pending, .otherOffice, .pending, .otherTask, .pending,
     .matched, .matched, .pending, .matched, .otherRole, .otherRole, .otherRole, .otherRole] := by rfl

/- 《苏州市古树名木保护管理条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127cc08030c54
原文节选
第五条（节选）　市古树名木主管部门负责组织有关专家对古树名木进行鉴定分级，
分工和事项分别核对
-/
def check_1df5fb211bee_5 : Rule :=
  ⟨"市古树名木主管部门", "", .responsible, none, "组织有关专家对古树名木进行鉴定分级"⟩
theorem rule_1df5fb211bee_5 (e : Evidence) :
    review check_1df5fb211bee_5 e = .matched ↔ confirmed check_1df5fb211bee_5 e :=
  matched_iff check_1df5fb211bee_5 e
example : tests check_1df5fb211bee_5 =
    [.matched, .outside, .pending, .otherOffice, .pending, .otherTask, .pending,
     .matched, .matched, .pending, .matched, .otherRole, .otherRole, .otherRole, .otherRole] := by rfl

/- 《苏州市湿地保护条例》
https://flk.npc.gov.cn/detail?id=ff8081819b697220019b733fa6a40814
原文节选
第五条（节选）　林业部门负责本行政区域内湿地资源的监督管理，
分工和明示地域核对
-/
def check_e1a12cb1528a_5 : Rule :=
  ⟨"林业部门", "", .responsible, (some "本行政区域内"), "湿地资源的监督管理"⟩
theorem rule_e1a12cb1528a_5 (e : Evidence) :
    review check_e1a12cb1528a_5 e = .matched ↔ confirmed check_e1a12cb1528a_5 e :=
  matched_iff check_e1a12cb1528a_5 e
example : tests check_e1a12cb1528a_5 =
    [.matched, .outside, .pending, .otherOffice, .pending, .otherTask, .pending,
     .outsideArea, .pending, .pending, .matched, .otherRole, .otherRole, .otherRole, .otherRole] := by rfl

/- 《苏州市献血条例》
https://flk.npc.gov.cn/detail?id=ff8080816fbc57c101712a54ef814060
原文节选
第十三条（节选）　卫生健康行政部门负责拟订年度献血计划，
分工和事项分别核对
-/
def check_c99da1dd989b_13 : Rule :=
  ⟨"卫生健康行政部门", "", .responsible, none, "拟订年度献血计划"⟩
theorem rule_c99da1dd989b_13 (e : Evidence) :
    review check_c99da1dd989b_13 e = .matched ↔ confirmed check_c99da1dd989b_13 e :=
  matched_iff check_c99da1dd989b_13 e
example : tests check_c99da1dd989b_13 =
    [.matched, .outside, .pending, .otherOffice, .pending, .otherTask, .pending,
     .matched, .matched, .pending, .matched, .otherRole, .otherRole, .otherRole, .otherRole] := by rfl

end LocalLaw.Supplement
