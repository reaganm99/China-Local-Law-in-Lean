import LocalLaw.MandateChecks

/- 核对同一事项的承办主体、权限和完整办理行为。会同单位必须和牵头方共同办理。
前文、上下文、时限和例外须由外部先核准。未发现办理记录不能据此推定违反义务。
提请、审议等环节不意味着提案已获通过。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.MandateChecks
open LocalLaw.Conditional (Fact)

/- 《汕尾市制定地方性法规条例》
https://flk.npc.gov.cn/detail?id=ff8081819014ec3f01905c8ce659499c
原文节选
第十七条（节选）　立法规划和立法计划由市人民代表大会常务委员会主任会议通过并向社会公布，并抄报省人民代表大会常务委员会法制工作机构。
办理事项与权限核对
-/
def check_689b32c685c6_17 : Rule :=
  ⟨"立法规划和立法计划", "市人民代表大会常务委员会主任会议", none, "通过并向社会公布，并抄报省人民代表大会常务委员会法制工作机构", false⟩
theorem rule_689b32c685c6_17 (e : Evidence) :
    review check_689b32c685c6_17 e = seen check_689b32c685c6_17 ↔
    e.scope check_689b32c685c6_17.context = .yes ∧ e.linked = .yes ∧
    e.actor check_689b32c685c6_17.principal = .yes ∧ e.competent check_689b32c685c6_17.principal check_689b32c685c6_17.act = .yes ∧
    partnerStatus check_689b32c685c6_17 e = .yes ∧ e.recorded check_689b32c685c6_17.act = .yes :=
  seen_iff check_689b32c685c6_17 e
example : tests check_689b32c685c6_17 =
    [.recorded, .outside, .pending, .unrelated, .pending, .wrongActor, .pending, .wrongRemit, .pending,
     .recorded, .recorded, .notRecorded, .pending] := by rfl

end LocalLaw.Supplement
