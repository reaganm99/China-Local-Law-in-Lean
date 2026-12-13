import LocalLaw.CaseRoles

/- 核对一次行为及其明列限定。限定语与行动按原文分段，须结合整个节选理解。
外部先核准前文、主体、适用条件、后续分句、并列选项、期限与例外。
缺项仅指该记录。不据此推断整条是否履行或是否违法。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.CaseRoles

/- 《海北藏族自治州人民代表大会及其常务委员会立法条例》
https://flk.npc.gov.cn/detail?id=ff8081818f19d612018f2d3a045335aa
原文节选
第十二条（节选）　立法规划和立法计划一般不作调整，确需调整的，有关机关或者组织应当向常务委员会提出报告，
向字限定与同案行为核对
-/
def check_8a2adb595eb6_12 : Rule :=
  ⟨"立法规划和立法计划一般不作调整，确需调整的，有关机关或者组织", false, .toward, "常务委员会", "提出", "报告"⟩
theorem rule_8a2adb595eb6_12 (e : Evidence) :
    review check_8a2adb595eb6_12 e = .matched ↔ confirmed check_8a2adb595eb6_12 e :=
  matched_iff check_8a2adb595eb6_12 e
example : tests check_8a2adb595eb6_12 =
    [.matched, .outside, .pending, .missing, .pending, .pending, .separate, .pending, .wrongRole,
     .matched, .wrongRole, .wrongRole, .wrongRole, .wrongRole, .wrongRole, .wrongRole] := by rfl

/- 《海北藏族自治州人民代表大会及其常务委员会立法条例》
https://flk.npc.gov.cn/detail?id=ff8081818f19d612018f2d3a045335aa
原文节选
第五十三条（节选）　州人民代表大会及其常务委员会根据区域协调发展的需要，可以与有关设区的市、自治州人民代表大会及其常务委员会建立区域协同立法工作机制，
与字限定与同案行为核对
-/
def check_8a2adb595eb6_53 : Rule :=
  ⟨"州人民代表大会及其常务委员会根据区域协调发展的需要，", true, .withParty, "有关设区的市、自治州人民代表大会及其常务委员会", "建立", "区域协同立法工作机制"⟩
theorem rule_8a2adb595eb6_53 (e : Evidence) :
    review check_8a2adb595eb6_53 e = .matched ↔ confirmed check_8a2adb595eb6_53 e :=
  matched_iff check_8a2adb595eb6_53 e
example : tests check_8a2adb595eb6_53 =
    [.matched, .outside, .pending, .unused, .pending, .pending, .separate, .pending, .wrongRole,
     .wrongRole, .wrongRole, .wrongRole, .wrongRole, .matched, .wrongRole, .wrongRole] := by rfl

end LocalLaw.Supplement
