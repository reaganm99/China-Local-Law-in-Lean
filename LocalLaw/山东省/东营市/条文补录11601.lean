import LocalLaw.ReferralSteps

/- 节选句中一个报送或提请环节。外部先确认主体、事项、权限、适用条件和例外。
按原词核对报送动作、接收机关和所请事项。备案只另核收件，审议审批等核办理事实，
批准通过等核肯定结果，决定和表决只核有无相应动作。仅知报出时保留后续结果未知。
期限、后续效力、其他程序和整条的履行另核。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.ReferralSteps
open LocalLaw.Conditional (Fact)

/- 《东营市社会治理网格化服务管理条例》
https://flk.npc.gov.cn/detail?id=ff808181862ee02d0186351945311c04
原文节选
第八条（节选）　网格由乡镇（街道）网格化工作机构会同有关部门、单位，按照任务相当、规模适度、方便管理、边界清晰的标准划分，经县（区）网格化工作机构批准，报市网格化工作机构备案。
备案报送与收件事实
-/
def check_cec95c5852a0_8 : Rule :=
  ⟨"网格由乡镇（街道）网格化工作机构会同有关部门、单位，按照任务相当、规模适度、方便管理、边界清晰的标准划分，经县（区）网格化工作机构批准，", "报", "市网格化工作机构", "备案", .filing⟩
theorem rule_cec95c5852a0_8 (e : Evidence) :
    review check_cec95c5852a0_8 e = .confirmed ↔ e.scope check_cec95c5852a0_8.context = .yes ∧ e.sameMatter = .yes ∧
      e.sent check_cec95c5852a0_8.send = .yes ∧ e.recipient check_cec95c5852a0_8.office = .yes ∧
      e.purpose check_cec95c5852a0_8.act = .yes ∧ outcome check_cec95c5852a0_8 e = .yes :=
  confirmed_iff check_cec95c5852a0_8 e
example : tests check_cec95c5852a0_8 =
    [.confirmed, .outside, .pending, .unrelated, .pending, .notSent, .pending,
     .wrongRecipient, .pending, .wrongPurpose, .pending, .noOutcome, .confirmed, .confirmed, .confirmed, .confirmed, .sentOnly] := by rfl

end LocalLaw.Supplement
