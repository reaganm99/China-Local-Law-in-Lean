import LocalLaw.MandateChecks

/- 核对同一事项的承办主体、权限和完整办理行为。会同单位必须和牵头方共同办理。
前文、上下文、时限和例外须由外部先核准。未发现办理记录不能据此推定违反义务。
提请、审议等环节不意味着提案已获通过。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.MandateChecks
open LocalLaw.Conditional (Fact)

/- 《阜新市城市机动车停车条例》
https://flk.npc.gov.cn/detail?id=ff8081819228918701926631fe2e57f3
原文节选
第二十六条（节选）　有关公职人员在停车管理中不依法履行职责的，由有关机关依法予以处置。
办理事项与权限核对
-/
def check_51a6279df315_26 : Rule :=
  ⟨"有关公职人员在停车管理中不依法履行职责的，", "有关机关", none, "依法予以处置", false⟩
theorem rule_51a6279df315_26 (e : Evidence) :
    review check_51a6279df315_26 e = seen check_51a6279df315_26 ↔
    e.scope check_51a6279df315_26.context = .yes ∧ e.linked = .yes ∧
    e.actor check_51a6279df315_26.principal = .yes ∧ e.competent check_51a6279df315_26.principal check_51a6279df315_26.act = .yes ∧
    partnerStatus check_51a6279df315_26 e = .yes ∧ e.recorded check_51a6279df315_26.act = .yes :=
  seen_iff check_51a6279df315_26 e
example : tests check_51a6279df315_26 =
    [.recorded, .outside, .pending, .unrelated, .pending, .wrongActor, .pending, .wrongRemit, .pending,
     .recorded, .recorded, .notRecorded, .pending] := by rfl

/- 《阜新市细河保护条例》
https://flk.npc.gov.cn/detail?id=ff8081819228918701926636464f580e
原文节选
第四十六条（节选）　有关公职人员在细河生态环境保护和高质量发展工作中不依法履行职责的，由有关机关依法予以处置。
办理事项与权限核对
-/
def check_99b2301e1739_46 : Rule :=
  ⟨"有关公职人员在细河生态环境保护和高质量发展工作中不依法履行职责的，", "有关机关", none, "依法予以处置", false⟩
theorem rule_99b2301e1739_46 (e : Evidence) :
    review check_99b2301e1739_46 e = seen check_99b2301e1739_46 ↔
    e.scope check_99b2301e1739_46.context = .yes ∧ e.linked = .yes ∧
    e.actor check_99b2301e1739_46.principal = .yes ∧ e.competent check_99b2301e1739_46.principal check_99b2301e1739_46.act = .yes ∧
    partnerStatus check_99b2301e1739_46 e = .yes ∧ e.recorded check_99b2301e1739_46.act = .yes :=
  seen_iff check_99b2301e1739_46 e
example : tests check_99b2301e1739_46 =
    [.recorded, .outside, .pending, .unrelated, .pending, .wrongActor, .pending, .wrongRemit, .pending,
     .recorded, .recorded, .notRecorded, .pending] := by rfl

end LocalLaw.Supplement
