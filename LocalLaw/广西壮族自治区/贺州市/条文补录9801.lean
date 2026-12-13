import LocalLaw.MandateChecks

/- 核对同一事项的承办主体、权限和完整办理行为。会同单位必须和牵头方共同办理。
前文、上下文、时限和例外须由外部先核准。未发现办理记录不能据此推定违反义务。
提请、审议等环节不意味着提案已获通过。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.MandateChecks
open LocalLaw.Conditional (Fact)

/- 《贺州市立法条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54a6401a0225f447869ba
原文节选
第五十五条（节选）　经自治区人民代表大会常务委员会批准的法规，由常务委员会及时在常务委员会公报、贺州人大网和《贺州日报》上发布公告予以公布，并将有关材料依法备案。
办理事项与权限核对
-/
def check_89df44f09412_55 : Rule :=
  ⟨"经自治区人民代表大会常务委员会批准的法规，", "常务委员会", none, "及时在常务委员会公报、贺州人大网和《贺州日报》上发布公告予以公布，并将有关材料依法备案", false⟩
theorem rule_89df44f09412_55 (e : Evidence) :
    review check_89df44f09412_55 e = seen check_89df44f09412_55 ↔
    e.scope check_89df44f09412_55.context = .yes ∧ e.linked = .yes ∧
    e.actor check_89df44f09412_55.principal = .yes ∧ e.competent check_89df44f09412_55.principal check_89df44f09412_55.act = .yes ∧
    partnerStatus check_89df44f09412_55 e = .yes ∧ e.recorded check_89df44f09412_55.act = .yes :=
  seen_iff check_89df44f09412_55 e
example : tests check_89df44f09412_55 =
    [.recorded, .outside, .pending, .unrelated, .pending, .wrongActor, .pending, .wrongRemit, .pending,
     .recorded, .recorded, .notRecorded, .pending] := by rfl

end LocalLaw.Supplement
