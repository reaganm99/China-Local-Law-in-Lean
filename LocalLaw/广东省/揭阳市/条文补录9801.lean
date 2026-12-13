import LocalLaw.MandateChecks

/- 核对同一事项的承办主体、权限和完整办理行为。会同单位必须和牵头方共同办理。
前文、上下文、时限和例外须由外部先核准。未发现办理记录不能据此推定违反义务。
提请、审议等环节不意味着提案已获通过。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.MandateChecks
open LocalLaw.Conditional (Fact)

/- 《揭阳市全民义务植树条例》
https://flk.npc.gov.cn/detail?id=ff808181927f127601965c7a8325195e
原文节选
第十五条（节选）　尚未确认土地使用权的，由县级以上人民政府依法确定。
办理事项与权限核对
-/
def check_1c6400d2e016_15 : Rule :=
  ⟨"尚未确认土地使用权的，", "县级以上人民政府", none, "依法确定", false⟩
theorem rule_1c6400d2e016_15 (e : Evidence) :
    review check_1c6400d2e016_15 e = seen check_1c6400d2e016_15 ↔
    e.scope check_1c6400d2e016_15.context = .yes ∧ e.linked = .yes ∧
    e.actor check_1c6400d2e016_15.principal = .yes ∧ e.competent check_1c6400d2e016_15.principal check_1c6400d2e016_15.act = .yes ∧
    partnerStatus check_1c6400d2e016_15 e = .yes ∧ e.recorded check_1c6400d2e016_15.act = .yes :=
  seen_iff check_1c6400d2e016_15 e
example : tests check_1c6400d2e016_15 =
    [.recorded, .outside, .pending, .unrelated, .pending, .wrongActor, .pending, .wrongRemit, .pending,
     .recorded, .recorded, .notRecorded, .pending] := by rfl

/- 《揭阳市重点流域水环境保护条例》
https://flk.npc.gov.cn/detail?id=2c90e5bb692e8155016931e24d3c0a91
原文节选
第十八条（节选）　排污单位的重点水污染物排放总量控制指标，由县级以上人民政府生态环境主管部门根据本行政区域重点水污染物总量控制指标、排污单位现有排放量以及改善水环境质量的需要等因素科学予以核定。
办理事项与权限核对
-/
def check_ff3fc6fe5f77_18 : Rule :=
  ⟨"排污单位的重点水污染物排放总量控制指标，", "县级以上人民政府生态环境主管部门", none, "根据本行政区域重点水污染物总量控制指标、排污单位现有排放量以及改善水环境质量的需要等因素科学予以核定", false⟩
theorem rule_ff3fc6fe5f77_18 (e : Evidence) :
    review check_ff3fc6fe5f77_18 e = seen check_ff3fc6fe5f77_18 ↔
    e.scope check_ff3fc6fe5f77_18.context = .yes ∧ e.linked = .yes ∧
    e.actor check_ff3fc6fe5f77_18.principal = .yes ∧ e.competent check_ff3fc6fe5f77_18.principal check_ff3fc6fe5f77_18.act = .yes ∧
    partnerStatus check_ff3fc6fe5f77_18 e = .yes ∧ e.recorded check_ff3fc6fe5f77_18.act = .yes :=
  seen_iff check_ff3fc6fe5f77_18 e
example : tests check_ff3fc6fe5f77_18 =
    [.recorded, .outside, .pending, .unrelated, .pending, .wrongActor, .pending, .wrongRemit, .pending,
     .recorded, .recorded, .notRecorded, .pending] := by rfl

end LocalLaw.Supplement
