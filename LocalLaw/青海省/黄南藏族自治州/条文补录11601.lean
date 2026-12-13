import LocalLaw.ReferralSteps

/- 节选句中一个报送或提请环节。外部先确认主体、事项、权限、适用条件和例外。
按原词核对报送动作、接收机关和所请事项。备案只另核收件，审议审批等核办理事实，
批准通过等核肯定结果，决定和表决只核有无相应动作。仅知报出时保留后续结果未知。
期限、后续效力、其他程序和整条的履行另核。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.ReferralSteps
open LocalLaw.Conditional (Fact)

/- 《黄南藏族自治州人民代表大会及其常务委员会立法条例》
https://flk.npc.gov.cn/detail?id=ff8081819150415e0191b56bd8a126a6
原文节选
第三十一条（节选）　自治州人民代表大会审议通过的自治条例、单行条例和地方性法规，由常务委员会报请省人大常委会批准后，发布公告予以公布。
报请批准或通过与结果记录
-/
def check_79f67560119f_31 : Rule :=
  ⟨"自治州人民代表大会审议通过的自治条例、单行条例和地方性法规，由常务委员会", "报请", "省人大常委会", "批准", .approval⟩
theorem rule_79f67560119f_31 (e : Evidence) :
    review check_79f67560119f_31 e = .confirmed ↔ e.scope check_79f67560119f_31.context = .yes ∧ e.sameMatter = .yes ∧
      e.sent check_79f67560119f_31.send = .yes ∧ e.recipient check_79f67560119f_31.office = .yes ∧
      e.purpose check_79f67560119f_31.act = .yes ∧ outcome check_79f67560119f_31 e = .yes :=
  confirmed_iff check_79f67560119f_31 e
example : tests check_79f67560119f_31 =
    [.confirmed, .outside, .pending, .unrelated, .pending, .notSent, .pending,
     .wrongRecipient, .pending, .wrongPurpose, .pending, .confirmed, .confirmed, .noOutcome, .confirmed, .confirmed, .sentOnly] := by rfl

end LocalLaw.Supplement
