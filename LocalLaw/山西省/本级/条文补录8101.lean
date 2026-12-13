import LocalLaw.CaseRoles

/- 核对一次行为及其明列限定。限定语与行动按原文分段，须结合整个节选理解。
外部先核准前文、主体、适用条件、后续分句、并列选项、期限与例外。
缺项仅指该记录。不据此推断整条是否履行或是否违法。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.CaseRoles

/- 《山西省人民代表大会及其常务委员会讨论、决定重大事项的规定》
https://flk.npc.gov.cn/detail?id=4028abcc6127779301612892b2c0494f
原文节选
第十四条（节选）　省人民代表大会及其常务委员会作出的关于重大事项的决议、决定，常务委员会应当对其执行情况加强监督检查。
对字限定与同案行为核对
-/
def check_d67a9f2765f5_14 : Rule :=
  ⟨"省人民代表大会及其常务委员会作出的关于重大事项的决议、决定，常务委员会", false, .regarding, "其执行情况", "加强", "监督检查"⟩
theorem rule_d67a9f2765f5_14 (e : Evidence) :
    review check_d67a9f2765f5_14 e = .matched ↔ confirmed check_d67a9f2765f5_14 e :=
  matched_iff check_d67a9f2765f5_14 e
example : tests check_d67a9f2765f5_14 =
    [.matched, .outside, .pending, .missing, .pending, .pending, .separate, .pending, .wrongRole,
     .wrongRole, .wrongRole, .wrongRole, .matched, .wrongRole, .wrongRole, .wrongRole] := by rfl

end LocalLaw.Supplement
