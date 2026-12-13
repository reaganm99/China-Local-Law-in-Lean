import LocalLaw.DistrictRemit

/- 仅核对节选中列出的主体、角色和事项。明列地域时另查地域。
管辖、层级、简称和适用前提由外部核实，不由分工推断其他机关的权限。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.DistrictRemit

/- 《南昌市城市地下管线管理条例》
https://flk.npc.gov.cn/detail?id=ff8081819dba0be4019ddd6c78ee32ef
原文节选
第六条（节选）　管线单位负责所属地下管线的日常管理和维护，
分工和事项分别核对
-/
def check_34d68d0bc6cb_6 : Rule :=
  ⟨"管线单位", "", .responsible, none, "所属地下管线的日常管理和维护"⟩
theorem rule_34d68d0bc6cb_6 (e : Evidence) :
    review check_34d68d0bc6cb_6 e = .matched ↔ confirmed check_34d68d0bc6cb_6 e :=
  matched_iff check_34d68d0bc6cb_6 e
example : tests check_34d68d0bc6cb_6 =
    [.matched, .outside, .pending, .otherOffice, .pending, .otherTask, .pending,
     .matched, .matched, .pending, .matched, .otherRole, .otherRole, .otherRole, .otherRole] := by rfl

/- 《南昌市城市管理条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161280935c84b1e
原文节选
第五条（节选）　市人民政府负责组织本条例的实施，
分工和事项分别核对
-/
def check_9618c25b6bd6_5 : Rule :=
  ⟨"市人民政府", "", .responsible, none, "组织本条例的实施"⟩
theorem rule_9618c25b6bd6_5 (e : Evidence) :
    review check_9618c25b6bd6_5 e = .matched ↔ confirmed check_9618c25b6bd6_5 e :=
  matched_iff check_9618c25b6bd6_5 e
example : tests check_9618c25b6bd6_5 =
    [.matched, .outside, .pending, .otherOffice, .pending, .otherTask, .pending,
     .matched, .matched, .pending, .matched, .otherRole, .otherRole, .otherRole, .otherRole] := by rfl

/- 《南昌市工会劳动法律监督条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016128156477561f
原文节选
第十三条（节选）　市总工会劳动法律监督委员会具体负责组织、协调、指导全市的工会劳动法律监督工作。
分工和事项分别核对
-/
def check_e02a24ca1f51_13 : Rule :=
  ⟨"市总工会劳动法律监督委员会", "具体", .responsible, none, "组织、协调、指导全市的工会劳动法律监督工作"⟩
theorem rule_e02a24ca1f51_13 (e : Evidence) :
    review check_e02a24ca1f51_13 e = .matched ↔ confirmed check_e02a24ca1f51_13 e :=
  matched_iff check_e02a24ca1f51_13 e
example : tests check_e02a24ca1f51_13 =
    [.matched, .outside, .pending, .otherOffice, .pending, .otherTask, .pending,
     .matched, .matched, .pending, .matched, .otherRole, .otherRole, .otherRole, .otherRole] := by rfl

end LocalLaw.Supplement
