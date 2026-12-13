import LocalLaw.MandateChecks

/- 核对同一事项的承办主体、权限和完整办理行为。会同单位必须和牵头方共同办理。
前文、上下文、时限和例外须由外部先核准。未发现办理记录不能据此推定违反义务。
提请、审议等环节不意味着提案已获通过。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.MandateChecks
open LocalLaw.Conditional (Fact)

/- 《通辽市人民代表大会及其常务委员会立法条例》
https://flk.npc.gov.cn/detail?id=ff80818190734f1d0190951f5b181612
原文节选
第三十二条（节选）　常务委员会会议第一次审议地方性法规案时，在全体会议上听取提案人的说明，由分组会议进行审议。
办理事项与权限核对
-/
def check_a8ecf7dec67f_32 : Rule :=
  ⟨"常务委员会会议第一次审议地方性法规案时，在全体会议上听取提案人的说明，", "分组会议", none, "进行审议", false⟩
theorem rule_a8ecf7dec67f_32 (e : Evidence) :
    review check_a8ecf7dec67f_32 e = seen check_a8ecf7dec67f_32 ↔
    e.scope check_a8ecf7dec67f_32.context = .yes ∧ e.linked = .yes ∧
    e.actor check_a8ecf7dec67f_32.principal = .yes ∧ e.competent check_a8ecf7dec67f_32.principal check_a8ecf7dec67f_32.act = .yes ∧
    partnerStatus check_a8ecf7dec67f_32 e = .yes ∧ e.recorded check_a8ecf7dec67f_32.act = .yes :=
  seen_iff check_a8ecf7dec67f_32 e
example : tests check_a8ecf7dec67f_32 =
    [.recorded, .outside, .pending, .unrelated, .pending, .wrongActor, .pending, .wrongRemit, .pending,
     .recorded, .recorded, .notRecorded, .pending] := by rfl

/- 《通辽市罕山国家级自然保护区条例》
https://flk.npc.gov.cn/detail?id=ff808181927f0e7b0196618f7a9f1e02
原文节选
第八条（节选）　对主动迁移或者深埋不留坟头的，由政府给予适当补助。
办理事项与权限核对
-/
def check_8b0ce4593f62_8 : Rule :=
  ⟨"对主动迁移或者深埋不留坟头的，", "政府", none, "给予适当补助", false⟩
theorem rule_8b0ce4593f62_8 (e : Evidence) :
    review check_8b0ce4593f62_8 e = seen check_8b0ce4593f62_8 ↔
    e.scope check_8b0ce4593f62_8.context = .yes ∧ e.linked = .yes ∧
    e.actor check_8b0ce4593f62_8.principal = .yes ∧ e.competent check_8b0ce4593f62_8.principal check_8b0ce4593f62_8.act = .yes ∧
    partnerStatus check_8b0ce4593f62_8 e = .yes ∧ e.recorded check_8b0ce4593f62_8.act = .yes :=
  seen_iff check_8b0ce4593f62_8 e
example : tests check_8b0ce4593f62_8 =
    [.recorded, .outside, .pending, .unrelated, .pending, .wrongActor, .pending, .wrongRemit, .pending,
     .recorded, .recorded, .notRecorded, .pending] := by rfl

end LocalLaw.Supplement
