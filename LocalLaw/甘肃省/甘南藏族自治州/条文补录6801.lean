import LocalLaw.DistrictRemit

/- 仅核对节选中列出的主体、角色和事项。明列地域时另查地域。
管辖、层级、简称和适用前提由外部核实，不由分工推断其他机关的权限。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.DistrictRemit

/- 《甘肃省甘南藏族自治州地方立法条例》
https://flk.npc.gov.cn/detail?id=2c90e5ba6a291d8f016c41e4aa3436a3
原文节选
第二十一条（节选）　自治州人民代表大会有关专门委员会负责起草或者组织起草的法规草案稿，
分工和事项分别核对
-/
def check_e170ceb835b4_21 : Rule :=
  ⟨"自治州人民代表大会有关专门委员会", "", .responsible, none, "起草或者组织起草的法规草案稿"⟩
theorem rule_e170ceb835b4_21 (e : Evidence) :
    review check_e170ceb835b4_21 e = .matched ↔ confirmed check_e170ceb835b4_21 e :=
  matched_iff check_e170ceb835b4_21 e
example : tests check_e170ceb835b4_21 =
    [.matched, .outside, .pending, .otherOffice, .pending, .otherTask, .pending,
     .matched, .matched, .pending, .matched, .otherRole, .otherRole, .otherRole, .otherRole] := by rfl

/- 《甘肃省甘南藏族自治州地方立法条例》
https://flk.npc.gov.cn/detail?id=2c90e5ba6a291d8f016c41e4aa3436a3
原文节选
第五十一条（节选）　常务委员会法制工作委员会负责对自治条例、单行条例和地方性法规解释的要求进行审查，
分工和事项分别核对
-/
def check_e170ceb835b4_51 : Rule :=
  ⟨"常务委员会法制工作委员会", "", .responsible, none, "对自治条例、单行条例和地方性法规解释的要求进行审查"⟩
theorem rule_e170ceb835b4_51 (e : Evidence) :
    review check_e170ceb835b4_51 e = .matched ↔ confirmed check_e170ceb835b4_51 e :=
  matched_iff check_e170ceb835b4_51 e
example : tests check_e170ceb835b4_51 =
    [.matched, .outside, .pending, .otherOffice, .pending, .otherTask, .pending,
     .matched, .matched, .pending, .matched, .otherRole, .otherRole, .otherRole, .otherRole] := by rfl

end LocalLaw.Supplement
