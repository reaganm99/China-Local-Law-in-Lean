import LocalLaw.ReferralSteps

/- 节选句中一个报送或提请环节。外部先确认主体、事项、权限、适用条件和例外。
按原词核对报送动作、接收机关和所请事项。备案只另核收件，审议审批等核办理事实，
批准通过等核肯定结果，决定和表决只核有无相应动作。仅知报出时保留后续结果未知。
期限、后续效力、其他程序和整条的履行另核。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.ReferralSteps
open LocalLaw.Conditional (Fact)

/- 《呼和浩特市人民代表大会议事规则》
https://flk.npc.gov.cn/detail?id=ff8081818793d8520187bc9bbbe25258
原文节选
第四十二条（节选）　市国民经济和社会发展计划、预算经市人民代表大会批准后，在执行过程中必须作部分调整的，市人民政府应当将调整方案提请市人民代表大会常务委员会审查批准。
报请批准或通过与结果记录
-/
def check_c55ad1cb84af_42 : Rule :=
  ⟨"市国民经济和社会发展计划、预算经市人民代表大会批准后，在执行过程中必须作部分调整的，市人民政府应当将调整方案", "提请", "市人民代表大会常务委员会", "审查批准", .approval⟩
theorem rule_c55ad1cb84af_42 (e : Evidence) :
    review check_c55ad1cb84af_42 e = .confirmed ↔ e.scope check_c55ad1cb84af_42.context = .yes ∧ e.sameMatter = .yes ∧
      e.sent check_c55ad1cb84af_42.send = .yes ∧ e.recipient check_c55ad1cb84af_42.office = .yes ∧
      e.purpose check_c55ad1cb84af_42.act = .yes ∧ outcome check_c55ad1cb84af_42 e = .yes :=
  confirmed_iff check_c55ad1cb84af_42 e
example : tests check_c55ad1cb84af_42 =
    [.confirmed, .outside, .pending, .unrelated, .pending, .notSent, .pending,
     .wrongRecipient, .pending, .wrongPurpose, .pending, .confirmed, .confirmed, .noOutcome, .confirmed, .confirmed, .sentOnly] := by rfl

end LocalLaw.Supplement
