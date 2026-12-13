import LocalLaw.DistrictRemit

/- 仅核对节选中列出的主体、角色和事项。明列地域时另查地域。
管辖、层级、简称和适用前提由外部核实，不由分工推断其他机关的权限。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.DistrictRemit

/- 《武汉市人民代表大会代表议案和建议工作条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161281256d952e8
原文节选
第四条（节选）　市人民代表大会常务委员会负责本条例的实施。
分工和事项分别核对
-/
def check_17f5b6d06518_4 : Rule :=
  ⟨"市人民代表大会常务委员会", "", .responsible, none, "本条例的实施"⟩
theorem rule_17f5b6d06518_4 (e : Evidence) :
    review check_17f5b6d06518_4 e = .matched ↔ confirmed check_17f5b6d06518_4 e :=
  matched_iff check_17f5b6d06518_4 e
example : tests check_17f5b6d06518_4 =
    [.matched, .outside, .pending, .otherOffice, .pending, .otherTask, .pending,
     .matched, .matched, .pending, .matched, .otherRole, .otherRole, .otherRole, .otherRole] := by rfl

/- 《武汉市多元化解纠纷促进条例》
https://flk.npc.gov.cn/detail?id=ff808181981b4d9801982ffea7616561
原文节选
第八条（节选）　各级平安建设主管机关负责统筹推进矛盾纠纷多元预防化解综合机制建设，
分工和事项分别核对
-/
def check_a15f76180be2_8 : Rule :=
  ⟨"各级平安建设主管机关", "", .responsible, none, "统筹推进矛盾纠纷多元预防化解综合机制建设"⟩
theorem rule_a15f76180be2_8 (e : Evidence) :
    review check_a15f76180be2_8 e = .matched ↔ confirmed check_a15f76180be2_8 e :=
  matched_iff check_a15f76180be2_8 e
example : tests check_a15f76180be2_8 =
    [.matched, .outside, .pending, .otherOffice, .pending, .otherTask, .pending,
     .matched, .matched, .pending, .matched, .otherRole, .otherRole, .otherRole, .otherRole] := by rfl

/- 《武汉市政府投资项目审计条例》
https://flk.npc.gov.cn/detail?id=2c90e5bb65c68cfd0167af956eba24a5
原文节选
第十二条（节选）　审计机关组织审计政府投资项目所需经费，
分工和事项分别核对
-/
def check_d6ecd238b10b_12 : Rule :=
  ⟨"审计机关", "", .organize, none, "审计政府投资项目所需经费"⟩
theorem rule_d6ecd238b10b_12 (e : Evidence) :
    review check_d6ecd238b10b_12 e = .matched ↔ confirmed check_d6ecd238b10b_12 e :=
  matched_iff check_d6ecd238b10b_12 e
example : tests check_d6ecd238b10b_12 =
    [.matched, .outside, .pending, .otherOffice, .pending, .otherTask, .pending,
     .matched, .matched, .pending, .otherRole, .otherRole, .otherRole, .matched, .otherRole] := by rfl

/- 《武汉市湖泊保护条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54a6401a0478d5bf03878
原文节选
第八条（节选）　水行政主管部门负责对湖泊水域进行勘界，
分工和事项分别核对
-/
def check_5f86a9b1f830_8 : Rule :=
  ⟨"水行政主管部门", "", .responsible, none, "对湖泊水域进行勘界"⟩
theorem rule_5f86a9b1f830_8 (e : Evidence) :
    review check_5f86a9b1f830_8 e = .matched ↔ confirmed check_5f86a9b1f830_8 e :=
  matched_iff check_5f86a9b1f830_8 e
example : tests check_5f86a9b1f830_8 =
    [.matched, .outside, .pending, .otherOffice, .pending, .otherTask, .pending,
     .matched, .matched, .pending, .matched, .otherRole, .otherRole, .otherRole, .otherRole] := by rfl

end LocalLaw.Supplement
