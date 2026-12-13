import LocalLaw.MandateChecks

/- 核对同一事项的承办主体、权限和完整办理行为。会同单位必须和牵头方共同办理。
前文、上下文、时限和例外须由外部先核准。未发现办理记录不能据此推定违反义务。
提请、审议等环节不意味着提案已获通过。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.MandateChecks
open LocalLaw.Conditional (Fact)

/- 《绍兴会稽山古香榧群保护规定》
https://flk.npc.gov.cn/detail?id=2c90e5bb681ce12801685ad068de0f91
原文节选
第二条（节选）　古香榧群保护范围以及核心区的具体界线由市人民政府划定并向社会公布。
办理事项与权限核对
-/
def check_f2245953167f_2 : Rule :=
  ⟨"古香榧群保护范围以及核心区的具体界线", "市人民政府", none, "划定并向社会公布", false⟩
theorem rule_f2245953167f_2 (e : Evidence) :
    review check_f2245953167f_2 e = seen check_f2245953167f_2 ↔
    e.scope check_f2245953167f_2.context = .yes ∧ e.linked = .yes ∧
    e.actor check_f2245953167f_2.principal = .yes ∧ e.competent check_f2245953167f_2.principal check_f2245953167f_2.act = .yes ∧
    partnerStatus check_f2245953167f_2 e = .yes ∧ e.recorded check_f2245953167f_2.act = .yes :=
  seen_iff check_f2245953167f_2 e
example : tests check_f2245953167f_2 =
    [.recorded, .outside, .pending, .unrelated, .pending, .wrongActor, .pending, .wrongRemit, .pending,
     .recorded, .recorded, .notRecorded, .pending] := by rfl

end LocalLaw.Supplement
