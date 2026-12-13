import LocalLaw.CaseRoles

/- 核对一次行为及其明列限定。限定语与行动按原文分段，须结合整个节选理解。
外部先核准前文、主体、适用条件、后续分句、并列选项、期限与例外。
缺项仅指该记录。不据此推断整条是否履行或是否违法。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.CaseRoles

/- 《广西壮族自治区水污染防治条例》
https://flk.npc.gov.cn/detail?id=ff8080816fbc57c101707bd50bdb0699
原文节选
第六十二条（节选）　自治区建立健全并落实水环境生态保护补偿机制，下游受益地区应当对上游生态保护地区进行生态保护补偿。
对字限定与同案行为核对
-/
def check_3d2ad24e5d8b_62 : Rule :=
  ⟨"自治区建立健全并落实水环境生态保护补偿机制，下游受益地区", false, .regarding, "上游生态保护地区", "进行", "生态保护补偿"⟩
theorem rule_3d2ad24e5d8b_62 (e : Evidence) :
    review check_3d2ad24e5d8b_62 e = .matched ↔ confirmed check_3d2ad24e5d8b_62 e :=
  matched_iff check_3d2ad24e5d8b_62 e
example : tests check_3d2ad24e5d8b_62 =
    [.matched, .outside, .pending, .missing, .pending, .pending, .separate, .pending, .wrongRole,
     .wrongRole, .wrongRole, .wrongRole, .matched, .wrongRole, .wrongRole, .wrongRole] := by rfl

end LocalLaw.Supplement
