import LocalLaw.MandateChecks

/- 核对同一事项的承办主体、权限和完整办理行为。会同单位必须和牵头方共同办理。
前文、上下文、时限和例外须由外部先核准。未发现办理记录不能据此推定违反义务。
提请、审议等环节不意味着提案已获通过。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.MandateChecks
open LocalLaw.Conditional (Fact)

/- 《那曲市制定地方性法规条例》
https://flk.npc.gov.cn/detail?id=ff8081819f12cba7019f16b5303713d8
原文节选
第八条（节选）　其他地方性法规由市人民代表大会常务委员会制定。
办理事项与权限核对
-/
def check_ad4a4313dbf9_8 : Rule :=
  ⟨"其他地方性法规", "市人民代表大会常务委员会", none, "制定", false⟩
theorem rule_ad4a4313dbf9_8 (e : Evidence) :
    review check_ad4a4313dbf9_8 e = seen check_ad4a4313dbf9_8 ↔
    e.scope check_ad4a4313dbf9_8.context = .yes ∧ e.linked = .yes ∧
    e.actor check_ad4a4313dbf9_8.principal = .yes ∧ e.competent check_ad4a4313dbf9_8.principal check_ad4a4313dbf9_8.act = .yes ∧
    partnerStatus check_ad4a4313dbf9_8 e = .yes ∧ e.recorded check_ad4a4313dbf9_8.act = .yes :=
  seen_iff check_ad4a4313dbf9_8 e
example : tests check_ad4a4313dbf9_8 =
    [.recorded, .outside, .pending, .unrelated, .pending, .wrongActor, .pending, .wrongRemit, .pending,
     .recorded, .recorded, .notRecorded, .pending] := by rfl

end LocalLaw.Supplement
