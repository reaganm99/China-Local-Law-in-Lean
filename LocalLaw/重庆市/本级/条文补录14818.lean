import LocalLaw.MandateChecks

/- 核对同一事项的承办主体、权限和完整办理行为。会同单位必须和牵头方共同办理。
前文、上下文、时限和例外须由外部先核准。未发现办理记录不能据此推定违反义务。
提请、审议等环节不意味着提案已获通过。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.MandateChecks
open LocalLaw.Conditional (Fact)

/- 《重庆市生活垃圾管理条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff541ea01a05ad397eb5d2d
原文节选
第五条（节选）　生活垃圾管理事务性工作由其所属的环境卫生事务机构负责。
办理事项与权限核对
-/
def check_087a2ec4ec71_5 : Rule :=
  ⟨"生活垃圾管理事务性工作", "其所属的环境卫生事务机构", none, "负责", false⟩
theorem rule_087a2ec4ec71_5 (e : Evidence) :
    review check_087a2ec4ec71_5 e = seen check_087a2ec4ec71_5 ↔
    e.scope check_087a2ec4ec71_5.context = .yes ∧ e.linked = .yes ∧
    e.actor check_087a2ec4ec71_5.principal = .yes ∧ e.competent check_087a2ec4ec71_5.principal check_087a2ec4ec71_5.act = .yes ∧
    partnerStatus check_087a2ec4ec71_5 e = .yes ∧ e.recorded check_087a2ec4ec71_5.act = .yes :=
  seen_iff check_087a2ec4ec71_5 e
example : tests check_087a2ec4ec71_5 =
    [.recorded, .outside, .pending, .unrelated, .pending, .wrongActor, .pending, .wrongRemit, .pending,
     .recorded, .recorded, .notRecorded, .pending] := by rfl

end LocalLaw.Supplement
