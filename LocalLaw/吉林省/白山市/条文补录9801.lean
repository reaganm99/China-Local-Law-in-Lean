import LocalLaw.MandateChecks

/- 核对同一事项的承办主体、权限和完整办理行为。会同单位必须和牵头方共同办理。
前文、上下文、时限和例外须由外部先核准。未发现办理记录不能据此推定违反义务。
提请、审议等环节不意味着提案已获通过。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.MandateChecks
open LocalLaw.Conditional (Fact)

/- 《白山市人民代表大会及其常务委员会立法条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161282bcc2d6ed4
原文节选
第十七条（节选）　常务委员会会议第一次审议法规案，在全体会议听取提案人的说明，由分组会议进行初步审议。
办理事项与权限核对
-/
def check_443cceb2e3e1_17 : Rule :=
  ⟨"常务委员会会议第一次审议法规案，在全体会议听取提案人的说明，", "分组会议", none, "进行初步审议", false⟩
theorem rule_443cceb2e3e1_17 (e : Evidence) :
    review check_443cceb2e3e1_17 e = seen check_443cceb2e3e1_17 ↔
    e.scope check_443cceb2e3e1_17.context = .yes ∧ e.linked = .yes ∧
    e.actor check_443cceb2e3e1_17.principal = .yes ∧ e.competent check_443cceb2e3e1_17.principal check_443cceb2e3e1_17.act = .yes ∧
    partnerStatus check_443cceb2e3e1_17 e = .yes ∧ e.recorded check_443cceb2e3e1_17.act = .yes :=
  seen_iff check_443cceb2e3e1_17 e
example : tests check_443cceb2e3e1_17 =
    [.recorded, .outside, .pending, .unrelated, .pending, .wrongActor, .pending, .wrongRemit, .pending,
     .recorded, .recorded, .notRecorded, .pending] := by rfl

/- 《白山市养犬管理条例》
https://flk.npc.gov.cn/detail?id=ff80808172b5f6e30172dfac878c1577
原文节选
第二条（节选）　具体范围由所在区人民政府确定并公布。
办理事项与权限核对
-/
def check_95e45d76a4ab_2 : Rule :=
  ⟨"具体范围", "所在区人民政府", none, "确定并公布", false⟩
theorem rule_95e45d76a4ab_2 (e : Evidence) :
    review check_95e45d76a4ab_2 e = seen check_95e45d76a4ab_2 ↔
    e.scope check_95e45d76a4ab_2.context = .yes ∧ e.linked = .yes ∧
    e.actor check_95e45d76a4ab_2.principal = .yes ∧ e.competent check_95e45d76a4ab_2.principal check_95e45d76a4ab_2.act = .yes ∧
    partnerStatus check_95e45d76a4ab_2 e = .yes ∧ e.recorded check_95e45d76a4ab_2.act = .yes :=
  seen_iff check_95e45d76a4ab_2 e
example : tests check_95e45d76a4ab_2 =
    [.recorded, .outside, .pending, .unrelated, .pending, .wrongActor, .pending, .wrongRemit, .pending,
     .recorded, .recorded, .notRecorded, .pending] := by rfl

end LocalLaw.Supplement
