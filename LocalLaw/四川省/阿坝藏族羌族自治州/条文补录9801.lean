import LocalLaw.MandateChecks

/- 核对同一事项的承办主体、权限和完整办理行为。会同单位必须和牵头方共同办理。
前文、上下文、时限和例外须由外部先核准。未发现办理记录不能据此推定违反义务。
提请、审议等环节不意味着提案已获通过。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.MandateChecks
open LocalLaw.Conditional (Fact)

/- 《阿坝藏族羌族自治州立法条例》
https://flk.npc.gov.cn/detail?id=2c90e5bb6200722a016435fd957774ff
原文节选
第六十条（节选）　经省人民代表大会常务委员会批准的地方性法规、自治条例和单行条例，由常务委员会发布公告予以公布，并且在《阿坝藏族羌族自治州人民代表大会常务委员会公报》《阿坝日报》和阿坝州人大网站刊登。
办理事项与权限核对
-/
def check_73c48b1aaf1b_60 : Rule :=
  ⟨"经省人民代表大会常务委员会批准的地方性法规、自治条例和单行条例，", "常务委员会", none, "发布公告予以公布，并且在《阿坝藏族羌族自治州人民代表大会常务委员会公报》《阿坝日报》和阿坝州人大网站刊登", false⟩
theorem rule_73c48b1aaf1b_60 (e : Evidence) :
    review check_73c48b1aaf1b_60 e = seen check_73c48b1aaf1b_60 ↔
    e.scope check_73c48b1aaf1b_60.context = .yes ∧ e.linked = .yes ∧
    e.actor check_73c48b1aaf1b_60.principal = .yes ∧ e.competent check_73c48b1aaf1b_60.principal check_73c48b1aaf1b_60.act = .yes ∧
    partnerStatus check_73c48b1aaf1b_60 e = .yes ∧ e.recorded check_73c48b1aaf1b_60.act = .yes :=
  seen_iff check_73c48b1aaf1b_60 e
example : tests check_73c48b1aaf1b_60 =
    [.recorded, .outside, .pending, .unrelated, .pending, .wrongActor, .pending, .wrongRemit, .pending,
     .recorded, .recorded, .notRecorded, .pending] := by rfl

end LocalLaw.Supplement
