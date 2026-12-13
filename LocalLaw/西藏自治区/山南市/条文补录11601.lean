import LocalLaw.ReferralSteps

/- 节选句中一个报送或提请环节。外部先确认主体、事项、权限、适用条件和例外。
按原词核对报送动作、接收机关和所请事项。备案只另核收件，审议审批等核办理事实，
批准通过等核肯定结果，决定和表决只核有无相应动作。仅知报出时保留后续结果未知。
期限、后续效力、其他程序和整条的履行另核。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.ReferralSteps
open LocalLaw.Conditional (Fact)

/- 《山南市立法条例》
https://flk.npc.gov.cn/detail?id=2c90e5bb692e8155016a00214e27713a
原文节选
第五十条（节选）　报送批准的地方性法规，自治区人民代表大会常务委员会退回修改的，由法制委员会根据自治区人民代表大会常务委员会的修改意见，提出部分修改的地方性法规案，由主任会议决定列入常务委员会会议议程，依照本条例第五章规定审议和表决后，再报送自治区人民代表大会常务委员会批准。
报请批准或通过与结果记录
-/
def check_c9885e79679d_50 : Rule :=
  ⟨"报送批准的地方性法规，自治区人民代表大会常务委员会退回修改的，由法制委员会根据自治区人民代表大会常务委员会的修改意见，提出部分修改的地方性法规案，由主任会议决定列入常务委员会会议议程，依照本条例第五章规定审议和表决后，再", "报送", "自治区人民代表大会常务委员会", "批准", .approval⟩
theorem rule_c9885e79679d_50 (e : Evidence) :
    review check_c9885e79679d_50 e = .confirmed ↔ e.scope check_c9885e79679d_50.context = .yes ∧ e.sameMatter = .yes ∧
      e.sent check_c9885e79679d_50.send = .yes ∧ e.recipient check_c9885e79679d_50.office = .yes ∧
      e.purpose check_c9885e79679d_50.act = .yes ∧ outcome check_c9885e79679d_50 e = .yes :=
  confirmed_iff check_c9885e79679d_50 e
example : tests check_c9885e79679d_50 =
    [.confirmed, .outside, .pending, .unrelated, .pending, .notSent, .pending,
     .wrongRecipient, .pending, .wrongPurpose, .pending, .confirmed, .confirmed, .noOutcome, .confirmed, .confirmed, .sentOnly] := by rfl

end LocalLaw.Supplement
