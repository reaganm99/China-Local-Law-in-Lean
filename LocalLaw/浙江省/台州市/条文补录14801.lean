import LocalLaw.DistrictRemit

/- 仅核对节选中列出的主体、角色和事项。明列地域时另查地域。
管辖、层级、简称和适用前提由外部核实，不由分工推断其他机关的权限。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.DistrictRemit

/- 《台州府城墙保护条例》
https://flk.npc.gov.cn/detail?id=ff8081817c92ddac017ca1a9c0b17707
原文节选
第五条（节选）　临海市文物保护管理机构具体承担城墙的日常监测、风险评估、修缮加固、学术研究和档案管理等工作。
分工和事项分别核对
-/
def check_898bf84f1a66_5 : Rule :=
  ⟨"临海市文物保护管理机构", "具体", .undertake, none, "城墙的日常监测、风险评估、修缮加固、学术研究和档案管理等工作"⟩
theorem rule_898bf84f1a66_5 (e : Evidence) :
    review check_898bf84f1a66_5 e = .matched ↔ confirmed check_898bf84f1a66_5 e :=
  matched_iff check_898bf84f1a66_5 e
example : tests check_898bf84f1a66_5 =
    [.matched, .outside, .pending, .otherOffice, .pending, .otherTask, .pending,
     .matched, .matched, .pending, .otherRole, .otherRole, .otherRole, .otherRole, .matched] := by rfl

end LocalLaw.Supplement
