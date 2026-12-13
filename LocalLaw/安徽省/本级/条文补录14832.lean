import LocalLaw.ReferralSteps

/- 节选句中一个报送或提请环节。外部先确认主体、事项、权限、适用条件和例外。
按原词核对报送动作、接收机关和所请事项。备案只另核收件，审议审批等核办理事实，
批准通过等核肯定结果，决定和表决只核有无相应动作。仅知报出时保留后续结果未知。
期限、后续效力、其他程序和整条的履行另核。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.ReferralSteps
open LocalLaw.Conditional (Fact)

/- 《安徽省实施《中华人民共和国水法》办法》
https://flk.npc.gov.cn/detail?id=ff8081818073c95d018074535ec60c76
原文节选
第二十八条（节选）　江河水量分配方案和旱情紧急情况下的水量调度预案，由县级以上人民政府水行政主管部门根据流域规划和水中长期供求规划编制，报本级人民政府批准后执行。
报请批准或通过与结果记录
-/
def check_d947b7882b46_28 : Rule :=
  ⟨"江河水量分配方案和旱情紧急情况下的水量调度预案，由县级以上人民政府水行政主管部门根据流域规划和水中长期供求规划编制，", "报", "本级人民政府", "批准", .approval⟩
theorem rule_d947b7882b46_28 (e : Evidence) :
    review check_d947b7882b46_28 e = .confirmed ↔ e.scope check_d947b7882b46_28.context = .yes ∧ e.sameMatter = .yes ∧
      e.sent check_d947b7882b46_28.send = .yes ∧ e.recipient check_d947b7882b46_28.office = .yes ∧
      e.purpose check_d947b7882b46_28.act = .yes ∧ outcome check_d947b7882b46_28 e = .yes :=
  confirmed_iff check_d947b7882b46_28 e
example : tests check_d947b7882b46_28 =
    [.confirmed, .outside, .pending, .unrelated, .pending, .notSent, .pending,
     .wrongRecipient, .pending, .wrongPurpose, .pending, .confirmed, .confirmed, .noOutcome, .confirmed, .confirmed, .sentOnly] := by rfl

end LocalLaw.Supplement
