import LocalLaw.DistrictRemit

/- 仅核对节选中列出的主体、角色和事项。明列地域时另查地域。
管辖、层级、简称和适用前提由外部核实，不由分工推断其他机关的权限。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.DistrictRemit

/- 《萍乡市立法条例》
https://flk.npc.gov.cn/detail?id=ff80818199e72d6e019a4dbbe0660b36
原文节选
第八条（节选）　市人民代表大会常务委员会法制工作机构负责编制立法规划和拟订年度立法计划，
分工和事项分别核对
-/
def check_918c4982f5e0_8 : Rule :=
  ⟨"市人民代表大会常务委员会法制工作机构", "", .responsible, none, "编制立法规划和拟订年度立法计划"⟩
theorem rule_918c4982f5e0_8 (e : Evidence) :
    review check_918c4982f5e0_8 e = .matched ↔ confirmed check_918c4982f5e0_8 e :=
  matched_iff check_918c4982f5e0_8 e
example : tests check_918c4982f5e0_8 =
    [.matched, .outside, .pending, .otherOffice, .pending, .otherTask, .pending,
     .matched, .matched, .pending, .matched, .otherRole, .otherRole, .otherRole, .otherRole] := by rfl

/- 《萍乡市立法条例》
https://flk.npc.gov.cn/detail?id=ff80818199e72d6e019a4dbbe0660b36
原文节选
第五十七条（节选）　市人民代表大会常务委员会法制工作机构负责研究拟订法规解释草案，
分工和事项分别核对
-/
def check_918c4982f5e0_57 : Rule :=
  ⟨"市人民代表大会常务委员会法制工作机构", "", .responsible, none, "研究拟订法规解释草案"⟩
theorem rule_918c4982f5e0_57 (e : Evidence) :
    review check_918c4982f5e0_57 e = .matched ↔ confirmed check_918c4982f5e0_57 e :=
  matched_iff check_918c4982f5e0_57 e
example : tests check_918c4982f5e0_57 =
    [.matched, .outside, .pending, .otherOffice, .pending, .otherTask, .pending,
     .matched, .matched, .pending, .matched, .otherRole, .otherRole, .otherRole, .otherRole] := by rfl

end LocalLaw.Supplement
