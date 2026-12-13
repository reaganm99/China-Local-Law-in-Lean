import LocalLaw.ReferralSteps

/- 节选句中一个报送或提请环节。外部先确认主体、事项、权限、适用条件和例外。
按原词核对报送动作、接收机关和所请事项。备案只另核收件，审议审批等核办理事实，
批准通过等核肯定结果，决定和表决只核有无相应动作。仅知报出时保留后续结果未知。
期限、后续效力、其他程序和整条的履行另核。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.ReferralSteps
open LocalLaw.Conditional (Fact)

/- 《周口市城市绿化条例》
https://flk.npc.gov.cn/detail?id=ff8080816f8ed853016fa38f04282665
原文节选
第三十一条（节选）　行道树形成的城市林荫道，由市、县（市）人民政府确认为绿色廊道的，报同级人民代表大会常务委员会备案，并向社会公布。
备案报送与收件事实
-/
def check_c638dae2c9b7_31 : Rule :=
  ⟨"行道树形成的城市林荫道，由市、县（市）人民政府确认为绿色廊道的，", "报", "同级人民代表大会常务委员会", "备案", .filing⟩
theorem rule_c638dae2c9b7_31 (e : Evidence) :
    review check_c638dae2c9b7_31 e = .confirmed ↔ e.scope check_c638dae2c9b7_31.context = .yes ∧ e.sameMatter = .yes ∧
      e.sent check_c638dae2c9b7_31.send = .yes ∧ e.recipient check_c638dae2c9b7_31.office = .yes ∧
      e.purpose check_c638dae2c9b7_31.act = .yes ∧ outcome check_c638dae2c9b7_31 e = .yes :=
  confirmed_iff check_c638dae2c9b7_31 e
example : tests check_c638dae2c9b7_31 =
    [.confirmed, .outside, .pending, .unrelated, .pending, .notSent, .pending,
     .wrongRecipient, .pending, .wrongPurpose, .pending, .noOutcome, .confirmed, .confirmed, .confirmed, .confirmed, .sentOnly] := by rfl

end LocalLaw.Supplement
