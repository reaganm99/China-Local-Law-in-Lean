import LocalLaw.DistrictRemit

/- 仅核对节选中列出的主体、角色和事项。明列地域时另查地域。
管辖、层级、简称和适用前提由外部核实，不由分工推断其他机关的权限。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.DistrictRemit

/- 《宁夏回族自治区体育发展条例》
https://flk.npc.gov.cn/detail?id=ff80818198a7eafa0198f3ab6ea56a83
原文节选
第十二条（节选）　县级以上人民政府体育行政部门负责国家体育锻炼标准的实施，
分工和事项分别核对
-/
def check_d998ad322815_12 : Rule :=
  ⟨"县级以上人民政府体育行政部门", "", .responsible, none, "国家体育锻炼标准的实施"⟩
theorem rule_d998ad322815_12 (e : Evidence) :
    review check_d998ad322815_12 e = .matched ↔ confirmed check_d998ad322815_12 e :=
  matched_iff check_d998ad322815_12 e
example : tests check_d998ad322815_12 =
    [.matched, .outside, .pending, .otherOffice, .pending, .otherTask, .pending,
     .matched, .matched, .pending, .matched, .otherRole, .otherRole, .otherRole, .otherRole] := by rfl

/- 《宁夏回族自治区开发区高质量发展促进条例》
https://flk.npc.gov.cn/detail?id=ff8081819aedd759019b30cbccc108b2
原文节选
第五条（节选）　自治区人民政府工业和信息化部门负责指导协调开发区的产业规划和建设发展，
分工和事项分别核对
-/
def check_85dc92405fb4_5 : Rule :=
  ⟨"自治区人民政府工业和信息化部门", "", .responsible, none, "指导协调开发区的产业规划和建设发展"⟩
theorem rule_85dc92405fb4_5 (e : Evidence) :
    review check_85dc92405fb4_5 e = .matched ↔ confirmed check_85dc92405fb4_5 e :=
  matched_iff check_85dc92405fb4_5 e
example : tests check_85dc92405fb4_5 =
    [.matched, .outside, .pending, .otherOffice, .pending, .otherTask, .pending,
     .matched, .matched, .pending, .matched, .otherRole, .otherRole, .otherRole, .otherRole] := by rfl

/- 《宁夏回族自治区生活饮用水卫生监督管理条例》
https://flk.npc.gov.cn/detail?id=2c90e5ba6a291d8f016dcec106bc7c25
原文节选
第三十一条（节选）　农村集中式供水项目责任单位负责供水工程及设施的管理和维护，
分工和事项分别核对
-/
def check_ab2880f1a728_31 : Rule :=
  ⟨"农村集中式供水项目责任单位", "", .responsible, none, "供水工程及设施的管理和维护"⟩
theorem rule_ab2880f1a728_31 (e : Evidence) :
    review check_ab2880f1a728_31 e = .matched ↔ confirmed check_ab2880f1a728_31 e :=
  matched_iff check_ab2880f1a728_31 e
example : tests check_ab2880f1a728_31 =
    [.matched, .outside, .pending, .otherOffice, .pending, .otherTask, .pending,
     .matched, .matched, .pending, .matched, .otherRole, .otherRole, .otherRole, .otherRole] := by rfl

end LocalLaw.Supplement
