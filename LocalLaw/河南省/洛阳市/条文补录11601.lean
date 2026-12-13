import LocalLaw.ReferralSteps

/- 节选句中一个报送或提请环节。外部先确认主体、事项、权限、适用条件和例外。
按原词核对报送动作、接收机关和所请事项。备案只另核收件，审议审批等核办理事实，
批准通过等核肯定结果，决定和表决只核有无相应动作。仅知报出时保留后续结果未知。
期限、后续效力、其他程序和整条的履行另核。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.ReferralSteps
open LocalLaw.Conditional (Fact)

/- 《洛阳市人民代表大会及其常务委员会地方立法程序规定》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127d2889411d8
原文节选
第四十条（节选）　地方性法规经市人民代表大会及其常务委员会审议通过后，常务委员会应将提请批准的书面报告、通过的地方性法规文本及说明，并附有关资料报请省人民代表大会常务委员会批准。
报请批准或通过与结果记录
-/
def check_16dfab14d359_40 : Rule :=
  ⟨"地方性法规经市人民代表大会及其常务委员会审议通过后，常务委员会应将提请批准的书面报告、通过的地方性法规文本及说明，并附有关资料", "报请", "省人民代表大会常务委员会", "批准", .approval⟩
theorem rule_16dfab14d359_40 (e : Evidence) :
    review check_16dfab14d359_40 e = .confirmed ↔ e.scope check_16dfab14d359_40.context = .yes ∧ e.sameMatter = .yes ∧
      e.sent check_16dfab14d359_40.send = .yes ∧ e.recipient check_16dfab14d359_40.office = .yes ∧
      e.purpose check_16dfab14d359_40.act = .yes ∧ outcome check_16dfab14d359_40 e = .yes :=
  confirmed_iff check_16dfab14d359_40 e
example : tests check_16dfab14d359_40 =
    [.confirmed, .outside, .pending, .unrelated, .pending, .notSent, .pending,
     .wrongRecipient, .pending, .wrongPurpose, .pending, .confirmed, .confirmed, .noOutcome, .confirmed, .confirmed, .sentOnly] := by rfl

end LocalLaw.Supplement
