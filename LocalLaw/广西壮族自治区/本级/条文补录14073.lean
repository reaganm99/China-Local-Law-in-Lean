import LocalLaw.MandateChecks

/- 核对同一事项的承办主体、权限和完整办理行为。会同单位必须和牵头方共同办理。
前文、上下文、时限和例外须由外部先核准。未发现办理记录不能据此推定违反义务。
提请、审议等环节不意味着提案已获通过。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.MandateChecks
open LocalLaw.Conditional (Fact)

/- 《广西壮族自治区地质环境保护条例》
https://flk.npc.gov.cn/detail?id=ff808181927f0e7b0193d3e265e047a5
原文节选
第七条（节选）　全区年度地质环境公报由自治区人民政府自然资源行政主管部门发布。
办理事项与权限核对
-/
def check_092116ffa523_7 : Rule :=
  ⟨"全区年度地质环境公报", "自治区人民政府自然资源行政主管部门", none, "发布", false⟩
theorem rule_092116ffa523_7 (e : Evidence) :
    review check_092116ffa523_7 e = seen check_092116ffa523_7 ↔
    e.scope check_092116ffa523_7.context = .yes ∧ e.linked = .yes ∧
    e.actor check_092116ffa523_7.principal = .yes ∧ e.competent check_092116ffa523_7.principal check_092116ffa523_7.act = .yes ∧
    partnerStatus check_092116ffa523_7 e = .yes ∧ e.recorded check_092116ffa523_7.act = .yes :=
  seen_iff check_092116ffa523_7 e
example : tests check_092116ffa523_7 =
    [.recorded, .outside, .pending, .unrelated, .pending, .wrongActor, .pending, .wrongRemit, .pending,
     .recorded, .recorded, .notRecorded, .pending] := by rfl

end LocalLaw.Supplement
