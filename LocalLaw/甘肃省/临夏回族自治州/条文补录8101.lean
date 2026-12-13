import LocalLaw.CaseRoles

/- 核对一次行为及其明列限定。限定语与行动按原文分段，须结合整个节选理解。
外部先核准前文、主体、适用条件、后续分句、并列选项、期限与例外。
缺项仅指该记录。不据此推断整条是否履行或是否违法。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.CaseRoles

/- 《甘肃省临夏回族自治州人民代表大会及其常务委员会立法条例》
https://flk.npc.gov.cn/detail?id=ff8081818f19d3bc018f6f96f135093e
原文节选
第七条（节选）　自治州人民代表大会及其常务委员会对事关自治州经济社会发展和公众利益的重大立法事项，应当与政协委员、民主党派、工商联、无党派人士、人民团体和社会组织进行立法协商。
与字限定与同案行为核对
-/
def check_33bf3bc0a0e0_7 : Rule :=
  ⟨"自治州人民代表大会及其常务委员会对事关自治州经济社会发展和公众利益的重大立法事项，", false, .withParty, "政协委员、民主党派、工商联、无党派人士、人民团体和社会组织", "进行", "立法协商"⟩
theorem rule_33bf3bc0a0e0_7 (e : Evidence) :
    review check_33bf3bc0a0e0_7 e = .matched ↔ confirmed check_33bf3bc0a0e0_7 e :=
  matched_iff check_33bf3bc0a0e0_7 e
example : tests check_33bf3bc0a0e0_7 =
    [.matched, .outside, .pending, .missing, .pending, .pending, .separate, .pending, .wrongRole,
     .wrongRole, .wrongRole, .wrongRole, .wrongRole, .matched, .wrongRole, .wrongRole] := by rfl

end LocalLaw.Supplement
