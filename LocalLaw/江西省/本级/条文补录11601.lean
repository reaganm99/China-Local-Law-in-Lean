import LocalLaw.ReferralSteps

/- 节选句中一个报送或提请环节。外部先确认主体、事项、权限、适用条件和例外。
按原词核对报送动作、接收机关和所请事项。备案只另核收件，审议审批等核办理事实，
批准通过等核肯定结果，决定和表决只核有无相应动作。仅知报出时保留后续结果未知。
期限、后续效力、其他程序和整条的履行另核。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.ReferralSteps
open LocalLaw.Conditional (Fact)

/- 《江西省股份合作企业条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016128701be42e38
原文节选
第三十五条（节选）　实行土地作价折股经营，须经村民会议或者村民代表会议同意，并报乡镇人民政府批准。
报请批准或通过与结果记录
-/
def check_05dc7d1961b0_35 : Rule :=
  ⟨"实行土地作价折股经营，须经村民会议或者村民代表会议同意，并", "报", "乡镇人民政府", "批准", .approval⟩
theorem rule_05dc7d1961b0_35 (e : Evidence) :
    review check_05dc7d1961b0_35 e = .confirmed ↔ e.scope check_05dc7d1961b0_35.context = .yes ∧ e.sameMatter = .yes ∧
      e.sent check_05dc7d1961b0_35.send = .yes ∧ e.recipient check_05dc7d1961b0_35.office = .yes ∧
      e.purpose check_05dc7d1961b0_35.act = .yes ∧ outcome check_05dc7d1961b0_35 e = .yes :=
  confirmed_iff check_05dc7d1961b0_35 e
example : tests check_05dc7d1961b0_35 =
    [.confirmed, .outside, .pending, .unrelated, .pending, .notSent, .pending,
     .wrongRecipient, .pending, .wrongPurpose, .pending, .confirmed, .confirmed, .noOutcome, .confirmed, .confirmed, .sentOnly] := by rfl

end LocalLaw.Supplement
