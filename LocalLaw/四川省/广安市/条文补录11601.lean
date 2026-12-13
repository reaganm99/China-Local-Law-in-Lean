import LocalLaw.ReferralSteps

/- 节选句中一个报送或提请环节。外部先确认主体、事项、权限、适用条件和例外。
按原词核对报送动作、接收机关和所请事项。备案只另核收件，审议审批等核办理事实，
批准通过等核肯定结果，决定和表决只核有无相应动作。仅知报出时保留后续结果未知。
期限、后续效力、其他程序和整条的履行另核。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.ReferralSteps
open LocalLaw.Conditional (Fact)

/- 《邓小平故里历史文化遗存保护条例》
https://flk.npc.gov.cn/detail?id=ff8081817dc68a44017ddabf8b8c21b4
原文节选
第二十一条（节选）　（三）邓小平故里管理局应当每年向市人民政府报告保护工作，并报市人民代表大会常务委员会备案。
备案报送与收件事实
-/
def check_23d23624f703_21 : Rule :=
  ⟨"（三）邓小平故里管理局应当每年向市人民政府报告保护工作，并", "报", "市人民代表大会常务委员会", "备案", .filing⟩
theorem rule_23d23624f703_21 (e : Evidence) :
    review check_23d23624f703_21 e = .confirmed ↔ e.scope check_23d23624f703_21.context = .yes ∧ e.sameMatter = .yes ∧
      e.sent check_23d23624f703_21.send = .yes ∧ e.recipient check_23d23624f703_21.office = .yes ∧
      e.purpose check_23d23624f703_21.act = .yes ∧ outcome check_23d23624f703_21 e = .yes :=
  confirmed_iff check_23d23624f703_21 e
example : tests check_23d23624f703_21 =
    [.confirmed, .outside, .pending, .unrelated, .pending, .notSent, .pending,
     .wrongRecipient, .pending, .wrongPurpose, .pending, .noOutcome, .confirmed, .confirmed, .confirmed, .confirmed, .sentOnly] := by rfl

end LocalLaw.Supplement
