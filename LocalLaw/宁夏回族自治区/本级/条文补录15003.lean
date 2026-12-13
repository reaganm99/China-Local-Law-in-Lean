import LocalLaw.ReferralSteps

/- 节选句中一个报送或提请环节。外部先确认主体、事项、权限、适用条件和例外。
按原词核对报送动作、接收机关和所请事项。备案只另核收件，审议审批等核办理事实，
批准通过等核肯定结果，决定和表决只核有无相应动作。仅知报出时保留后续结果未知。
期限、后续效力、其他程序和整条的履行另核。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.ReferralSteps
open LocalLaw.Conditional (Fact)

/- 《宁夏回族自治区湿地保护条例》
https://flk.npc.gov.cn/detail?id=ff8081819014e99a01902f4f594a068e
原文节选
第十八条（节选）　建立自治区级湿地公园的，经自治区人民政府林业草原主管部门审核，并充分征求自然资源、水行政、住房城乡建设、生态环境、农业农村等部门意见后，报自治区人民政府批准。
报请批准或通过与结果记录
-/
def check_d54ad78be947_18 : Rule :=
  ⟨"建立自治区级湿地公园的，经自治区人民政府林业草原主管部门审核，并充分征求自然资源、水行政、住房城乡建设、生态环境、农业农村等部门意见后，", "报", "自治区人民政府", "批准", .approval⟩
theorem rule_d54ad78be947_18 (e : Evidence) :
    review check_d54ad78be947_18 e = .confirmed ↔ e.scope check_d54ad78be947_18.context = .yes ∧ e.sameMatter = .yes ∧
      e.sent check_d54ad78be947_18.send = .yes ∧ e.recipient check_d54ad78be947_18.office = .yes ∧
      e.purpose check_d54ad78be947_18.act = .yes ∧ outcome check_d54ad78be947_18 e = .yes :=
  confirmed_iff check_d54ad78be947_18 e
example : tests check_d54ad78be947_18 =
    [.confirmed, .outside, .pending, .unrelated, .pending, .notSent, .pending,
     .wrongRecipient, .pending, .wrongPurpose, .pending, .confirmed, .confirmed, .noOutcome, .confirmed, .confirmed, .sentOnly] := by rfl

end LocalLaw.Supplement
