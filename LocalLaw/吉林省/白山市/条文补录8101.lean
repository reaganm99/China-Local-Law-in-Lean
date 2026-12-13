import LocalLaw.CaseRoles

/- 核对一次行为及其明列限定。限定语与行动按原文分段，须结合整个节选理解。
外部先核准前文、主体、适用条件、后续分句、并列选项、期限与例外。
缺项仅指该记录。不据此推断整条是否履行或是否违法。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.CaseRoles

/- 《白山市浑江流域水环境保护条例》
https://flk.npc.gov.cn/detail?id=ff80818180adc6080180d0a190bf62ee
原文节选
第十一条（节选）　市人民政府应当与浑江全流域流经地的同级人民政府建立跨区域合作联合协调机制，
与字限定与同案行为核对
-/
def check_d69535dbb2d1_11 : Rule :=
  ⟨"市人民政府", false, .withParty, "浑江全流域流经地的同级人民政府", "建立", "跨区域合作联合协调机制"⟩
theorem rule_d69535dbb2d1_11 (e : Evidence) :
    review check_d69535dbb2d1_11 e = .matched ↔ confirmed check_d69535dbb2d1_11 e :=
  matched_iff check_d69535dbb2d1_11 e
example : tests check_d69535dbb2d1_11 =
    [.matched, .outside, .pending, .missing, .pending, .pending, .separate, .pending, .wrongRole,
     .wrongRole, .wrongRole, .wrongRole, .wrongRole, .matched, .wrongRole, .wrongRole] := by rfl

end LocalLaw.Supplement
