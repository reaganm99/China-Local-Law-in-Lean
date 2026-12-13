import LocalLaw.DistrictRemit

/- 仅核对节选中列出的主体、角色和事项。明列地域时另查地域。
管辖、层级、简称和适用前提由外部核实，不由分工推断其他机关的权限。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.DistrictRemit

/- 《铜川市海绵城市建设管理条例》
https://flk.npc.gov.cn/detail?id=ff8081818e750bc6018eb6478bd34be9
原文节选
第二十条（节选）　城市管理部门负责将海绵城市数据库和信息系统纳入市数字化城市管理系统平台，
分工和事项分别核对
-/
def check_68bf4bd9a833_20 : Rule :=
  ⟨"城市管理部门", "", .responsible, none, "将海绵城市数据库和信息系统纳入市数字化城市管理系统平台"⟩
theorem rule_68bf4bd9a833_20 (e : Evidence) :
    review check_68bf4bd9a833_20 e = .matched ↔ confirmed check_68bf4bd9a833_20 e :=
  matched_iff check_68bf4bd9a833_20 e
example : tests check_68bf4bd9a833_20 =
    [.matched, .outside, .pending, .otherOffice, .pending, .otherTask, .pending,
     .matched, .matched, .pending, .matched, .otherRole, .otherRole, .otherRole, .otherRole] := by rfl

/- 《铜川市魏长城保护条例》
https://flk.npc.gov.cn/detail?id=ff808181a1440bbc01a16149da290480
原文节选
第九条（节选）　魏长城保护机构负责魏长城日常养护、巡视监测、调查研究、社会宣传、组织和指导群众性保护活动等工作，
分工和事项分别核对
-/
def check_81a53972a5c9_9 : Rule :=
  ⟨"魏长城保护机构", "", .responsible, none, "魏长城日常养护、巡视监测、调查研究、社会宣传、组织和指导群众性保护活动等工作"⟩
theorem rule_81a53972a5c9_9 (e : Evidence) :
    review check_81a53972a5c9_9 e = .matched ↔ confirmed check_81a53972a5c9_9 e :=
  matched_iff check_81a53972a5c9_9 e
example : tests check_81a53972a5c9_9 =
    [.matched, .outside, .pending, .otherOffice, .pending, .otherTask, .pending,
     .matched, .matched, .pending, .matched, .otherRole, .otherRole, .otherRole, .otherRole] := by rfl

end LocalLaw.Supplement
