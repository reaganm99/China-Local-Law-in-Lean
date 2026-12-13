import LocalLaw.CaseRoles

/- 核对一次行为及其明列限定。限定语与行动按原文分段，须结合整个节选理解。
外部先核准前文、主体、适用条件、后续分句、并列选项、期限与例外。
缺项仅指该记录。不据此推断整条是否履行或是否违法。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.CaseRoles

/- 《荆州市沮漳河流域保护条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff541ea01a04758c2610350
原文节选
第四十七条（节选）　市、区人民代表大会常务委员会应当与沮漳河流域同级人民代表大会常务委员会建立监督协作机制，
与字限定与同案行为核对
-/
def check_eec162da5149_47 : Rule :=
  ⟨"市、区人民代表大会常务委员会", false, .withParty, "沮漳河流域同级人民代表大会常务委员会", "建立", "监督协作机制"⟩
theorem rule_eec162da5149_47 (e : Evidence) :
    review check_eec162da5149_47 e = .matched ↔ confirmed check_eec162da5149_47 e :=
  matched_iff check_eec162da5149_47 e
example : tests check_eec162da5149_47 =
    [.matched, .outside, .pending, .missing, .pending, .pending, .separate, .pending, .wrongRole,
     .wrongRole, .wrongRole, .wrongRole, .wrongRole, .matched, .wrongRole, .wrongRole] := by rfl

end LocalLaw.Supplement
