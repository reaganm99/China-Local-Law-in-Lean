import LocalLaw.ReferralSteps

/- 节选句中一个报送或提请环节。外部先确认主体、事项、权限、适用条件和例外。
按原词核对报送动作、接收机关和所请事项。备案只另核收件，审议审批等核办理事实，
批准通过等核肯定结果，决定和表决只核有无相应动作。仅知报出时保留后续结果未知。
期限、后续效力、其他程序和整条的履行另核。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.ReferralSteps
open LocalLaw.Conditional (Fact)

/- 《保定市城市更新条例》
https://flk.npc.gov.cn/detail?id=ff808181971b897301979b9e5f4d6314
原文节选
第十三条（节选）　市、县级人民政府城市更新主管部门依据城市更新规划，结合城市更新单元策划方案和城市更新项目库，编制城市更新年度计划，明确城市更新具体项目、区域规模、更新方式等内容，报本级人民政府批准。
报请批准或通过与结果记录
-/
def check_37a0abc9ece6_13 : Rule :=
  ⟨"市、县级人民政府城市更新主管部门依据城市更新规划，结合城市更新单元策划方案和城市更新项目库，编制城市更新年度计划，明确城市更新具体项目、区域规模、更新方式等内容，", "报", "本级人民政府", "批准", .approval⟩
theorem rule_37a0abc9ece6_13 (e : Evidence) :
    review check_37a0abc9ece6_13 e = .confirmed ↔ e.scope check_37a0abc9ece6_13.context = .yes ∧ e.sameMatter = .yes ∧
      e.sent check_37a0abc9ece6_13.send = .yes ∧ e.recipient check_37a0abc9ece6_13.office = .yes ∧
      e.purpose check_37a0abc9ece6_13.act = .yes ∧ outcome check_37a0abc9ece6_13 e = .yes :=
  confirmed_iff check_37a0abc9ece6_13 e
example : tests check_37a0abc9ece6_13 =
    [.confirmed, .outside, .pending, .unrelated, .pending, .notSent, .pending,
     .wrongRecipient, .pending, .wrongPurpose, .pending, .confirmed, .confirmed, .noOutcome, .confirmed, .confirmed, .sentOnly] := by rfl

end LocalLaw.Supplement
