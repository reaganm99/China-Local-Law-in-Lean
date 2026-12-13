import LocalLaw.CaseRoles

/- 核对一次行为及其明列限定。限定语与行动按原文分段，须结合整个节选理解。
外部先核准前文、主体、适用条件、后续分句、并列选项、期限与例外。
缺项仅指该记录。不据此推断整条是否履行或是否违法。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.CaseRoles

/- 《钦州市农贸市场管理条例》
https://flk.npc.gov.cn/detail?id=ff808181842c261c01847a78233f3683
原文节选
第十三条（节选）　开办者应当与经营者签订书面合同，
与字限定与同案行为核对
-/
def check_9e8259f8f749_13 : Rule :=
  ⟨"开办者", false, .withParty, "经营者", "签订", "书面合同"⟩
theorem rule_9e8259f8f749_13 (e : Evidence) :
    review check_9e8259f8f749_13 e = .matched ↔ confirmed check_9e8259f8f749_13 e :=
  matched_iff check_9e8259f8f749_13 e
example : tests check_9e8259f8f749_13 =
    [.matched, .outside, .pending, .missing, .pending, .pending, .separate, .pending, .wrongRole,
     .wrongRole, .wrongRole, .wrongRole, .wrongRole, .matched, .wrongRole, .wrongRole] := by rfl

/- 《钦州市历史文化街区保护条例》
https://flk.npc.gov.cn/detail?id=ff8080816eb1afb8016eb6daaa1d4c64
原文节选
第二十二条（节选）　历史文化街区保护范围内其他具有保护价值的建筑物、构筑物，在改造、改建或者修缮时应当与历史文化街区的传统格局和历史风貌相协调。
与字限定与同案行为核对
-/
def check_c2d1111a3d47_22 : Rule :=
  ⟨"历史文化街区保护范围内其他具有保护价值的建筑物、构筑物，在改造、改建或者修缮时", false, .withParty, "历史文化街区的传统格局和历史风貌", "相协调", ""⟩
theorem rule_c2d1111a3d47_22 (e : Evidence) :
    review check_c2d1111a3d47_22 e = .matched ↔ confirmed check_c2d1111a3d47_22 e :=
  matched_iff check_c2d1111a3d47_22 e
example : tests check_c2d1111a3d47_22 =
    [.matched, .outside, .pending, .missing, .pending, .pending, .separate, .pending, .wrongRole,
     .wrongRole, .wrongRole, .wrongRole, .wrongRole, .matched, .wrongRole, .wrongRole] := by rfl

end LocalLaw.Supplement
