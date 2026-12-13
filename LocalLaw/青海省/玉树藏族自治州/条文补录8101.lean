import LocalLaw.CaseRoles

/- 核对一次行为及其明列限定。限定语与行动按原文分段，须结合整个节选理解。
外部先核准前文、主体、适用条件、后续分句、并列选项、期限与例外。
缺项仅指该记录。不据此推断整条是否履行或是否违法。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.CaseRoles

/- 《玉树藏族自治州人民代表大会及其常务委员会立法条例》
https://flk.npc.gov.cn/detail?id=ff808181907350630190e9bc1f81200b
原文节选
第七条（节选）　自治州人民代表大会及其常务委员会对事关本行政区域经济社会发展和公众利益的重大立法事项，应当与政协委员、工商联、人民团体和社会组织等进行立法协商。
与字限定与同案行为核对
-/
def check_210033aa5c82_7 : Rule :=
  ⟨"自治州人民代表大会及其常务委员会对事关本行政区域经济社会发展和公众利益的重大立法事项，", false, .withParty, "政协委员、工商联、人民团体和社会组织等", "进行", "立法协商"⟩
theorem rule_210033aa5c82_7 (e : Evidence) :
    review check_210033aa5c82_7 e = .matched ↔ confirmed check_210033aa5c82_7 e :=
  matched_iff check_210033aa5c82_7 e
example : tests check_210033aa5c82_7 =
    [.matched, .outside, .pending, .missing, .pending, .pending, .separate, .pending, .wrongRole,
     .wrongRole, .wrongRole, .wrongRole, .wrongRole, .matched, .wrongRole, .wrongRole] := by rfl

end LocalLaw.Supplement
