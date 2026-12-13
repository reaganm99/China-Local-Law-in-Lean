import LocalLaw.ReferralSteps

/- 节选句中一个报送或提请环节。外部先确认主体、事项、权限、适用条件和例外。
按原词核对报送动作、接收机关和所请事项。备案只另核收件，审议审批等核办理事实，
批准通过等核肯定结果，决定和表决只核有无相应动作。仅知报出时保留后续结果未知。
期限、后续效力、其他程序和整条的履行另核。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.ReferralSteps
open LocalLaw.Conditional (Fact)

/- 《青海省实施《中华人民共和国草原法》办法》
https://flk.npc.gov.cn/detail?id=ff808081736ba7420174105c8db45c7f
原文节选
第十九条（节选）　县级以上人民政府林业草原主管部门会同有关部门，依据上一级草原保护、建设、利用规划，编制本行政区域的草原保护、建设、利用规划，报本级人民政府批准后实施。
报请批准或通过与结果记录
-/
def check_d4ff5d87c899_19 : Rule :=
  ⟨"县级以上人民政府林业草原主管部门会同有关部门，依据上一级草原保护、建设、利用规划，编制本行政区域的草原保护、建设、利用规划，", "报", "本级人民政府", "批准", .approval⟩
theorem rule_d4ff5d87c899_19 (e : Evidence) :
    review check_d4ff5d87c899_19 e = .confirmed ↔ e.scope check_d4ff5d87c899_19.context = .yes ∧ e.sameMatter = .yes ∧
      e.sent check_d4ff5d87c899_19.send = .yes ∧ e.recipient check_d4ff5d87c899_19.office = .yes ∧
      e.purpose check_d4ff5d87c899_19.act = .yes ∧ outcome check_d4ff5d87c899_19 e = .yes :=
  confirmed_iff check_d4ff5d87c899_19 e
example : tests check_d4ff5d87c899_19 =
    [.confirmed, .outside, .pending, .unrelated, .pending, .notSent, .pending,
     .wrongRecipient, .pending, .wrongPurpose, .pending, .confirmed, .confirmed, .noOutcome, .confirmed, .confirmed, .sentOnly] := by rfl

end LocalLaw.Supplement
