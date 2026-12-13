import LocalLaw.CaseRoles

/- 核对一次行为及其明列限定。限定语与行动按原文分段，须结合整个节选理解。
外部先核准前文、主体、适用条件、后续分句、并列选项、期限与例外。
缺项仅指该记录。不据此推断整条是否履行或是否违法。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.CaseRoles

/- 《黄南藏族自治州人民代表大会及其常务委员会立法条例》
https://flk.npc.gov.cn/detail?id=ff8081819150415e0191b56bd8a126a6
原文节选
第六十二条（节选）　自治州人民代表大会及其常务委员会根据区域协调发展的需要，可以与有关市州级人民代表大会及其常务委员会建立区域协同立法工作机制，
与字限定与同案行为核对
-/
def check_79f67560119f_62 : Rule :=
  ⟨"自治州人民代表大会及其常务委员会根据区域协调发展的需要，", true, .withParty, "有关市州级人民代表大会及其常务委员会", "建立", "区域协同立法工作机制"⟩
theorem rule_79f67560119f_62 (e : Evidence) :
    review check_79f67560119f_62 e = .matched ↔ confirmed check_79f67560119f_62 e :=
  matched_iff check_79f67560119f_62 e
example : tests check_79f67560119f_62 =
    [.matched, .outside, .pending, .unused, .pending, .pending, .separate, .pending, .wrongRole,
     .wrongRole, .wrongRole, .wrongRole, .wrongRole, .matched, .wrongRole, .wrongRole] := by rfl

end LocalLaw.Supplement
