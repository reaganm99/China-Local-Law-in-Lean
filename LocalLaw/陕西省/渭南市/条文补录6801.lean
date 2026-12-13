import LocalLaw.DistrictRemit

/- 仅核对节选中列出的主体、角色和事项。明列地域时另查地域。
管辖、层级、简称和适用前提由外部核实，不由分工推断其他机关的权限。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.DistrictRemit

/- 《渭南市北部山区生态环境保护条例》
https://flk.npc.gov.cn/detail?id=ff8081818d170bdb018d1b6c14fa11d9
原文节选
第四条（节选）　县（市）人民政府负责本行政区域内北部山区生态环境保护工作，
分工和明示地域核对
-/
def check_0373655375c3_4 : Rule :=
  ⟨"县（市）人民政府", "", .responsible, (some "本行政区域内"), "北部山区生态环境保护工作"⟩
theorem rule_0373655375c3_4 (e : Evidence) :
    review check_0373655375c3_4 e = .matched ↔ confirmed check_0373655375c3_4 e :=
  matched_iff check_0373655375c3_4 e
example : tests check_0373655375c3_4 =
    [.matched, .outside, .pending, .otherOffice, .pending, .otherTask, .pending,
     .outsideArea, .pending, .pending, .matched, .otherRole, .otherRole, .otherRole, .otherRole] := by rfl

/- 《渭南市魏长城保护条例》
https://flk.npc.gov.cn/detail?id=ff808181a1440bbc01a161614ae90659
原文节选
第九条（节选）　魏长城保护机构负责魏长城日常养护、巡视监测、调查研究、社会宣传、组织和指导群众性保护活动等工作，
分工和事项分别核对
-/
def check_96824477e22c_9 : Rule :=
  ⟨"魏长城保护机构", "", .responsible, none, "魏长城日常养护、巡视监测、调查研究、社会宣传、组织和指导群众性保护活动等工作"⟩
theorem rule_96824477e22c_9 (e : Evidence) :
    review check_96824477e22c_9 e = .matched ↔ confirmed check_96824477e22c_9 e :=
  matched_iff check_96824477e22c_9 e
example : tests check_96824477e22c_9 =
    [.matched, .outside, .pending, .otherOffice, .pending, .otherTask, .pending,
     .matched, .matched, .pending, .matched, .otherRole, .otherRole, .otherRole, .otherRole] := by rfl

end LocalLaw.Supplement
