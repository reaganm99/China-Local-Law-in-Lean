import LocalLaw.MandateChecks

/- 核对同一事项的承办主体、权限和完整办理行为。会同单位必须和牵头方共同办理。
前文、上下文、时限和例外须由外部先核准。未发现办理记录不能据此推定违反义务。
提请、审议等环节不意味着提案已获通过。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.MandateChecks
open LocalLaw.Conditional (Fact)

/- 《北海市养犬管理条例》
https://flk.npc.gov.cn/detail?id=ff8081819073506301912ae62b483a7f
原文节选
第四条（节选）　重点管理区的具体范围由市、县人民政府划定，并向社会公布。
办理事项与权限核对
-/
def check_87a1d7fc743c_4 : Rule :=
  ⟨"重点管理区的具体范围", "市、县人民政府", none, "划定，并向社会公布", false⟩
theorem rule_87a1d7fc743c_4 (e : Evidence) :
    review check_87a1d7fc743c_4 e = seen check_87a1d7fc743c_4 ↔
    e.scope check_87a1d7fc743c_4.context = .yes ∧ e.linked = .yes ∧
    e.actor check_87a1d7fc743c_4.principal = .yes ∧ e.competent check_87a1d7fc743c_4.principal check_87a1d7fc743c_4.act = .yes ∧
    partnerStatus check_87a1d7fc743c_4 e = .yes ∧ e.recorded check_87a1d7fc743c_4.act = .yes :=
  seen_iff check_87a1d7fc743c_4 e
example : tests check_87a1d7fc743c_4 =
    [.recorded, .outside, .pending, .unrelated, .pending, .wrongActor, .pending, .wrongRemit, .pending,
     .recorded, .recorded, .notRecorded, .pending] := by rfl

end LocalLaw.Supplement
