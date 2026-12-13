import LocalLaw.ReferralSteps

/- 节选句中一个报送或提请环节。外部先确认主体、事项、权限、适用条件和例外。
按原词核对报送动作、接收机关和所请事项。备案只另核收件，审议审批等核办理事实，
批准通过等核肯定结果，决定和表决只核有无相应动作。仅知报出时保留后续结果未知。
期限、后续效力、其他程序和整条的履行另核。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.ReferralSteps
open LocalLaw.Conditional (Fact)

/- 《福建省森林和野生动物类型自然保护区管理条例》
https://flk.npc.gov.cn/detail?id=2c90e5b9692e8253016998f59978689a
原文节选
第十四条（节选）　保护区总体规划和近、中期建设发展规划，由所在地林业行政主管部门或者由保护区管理机构编制，按规定报上级林业行政主管部门批准后实施。
报请批准或通过与结果记录
-/
def check_8c2a5e439b99_14 : Rule :=
  ⟨"保护区总体规划和近、中期建设发展规划，由所在地林业行政主管部门或者由保护区管理机构编制，按规定", "报", "上级林业行政主管部门", "批准", .approval⟩
theorem rule_8c2a5e439b99_14 (e : Evidence) :
    review check_8c2a5e439b99_14 e = .confirmed ↔ e.scope check_8c2a5e439b99_14.context = .yes ∧ e.sameMatter = .yes ∧
      e.sent check_8c2a5e439b99_14.send = .yes ∧ e.recipient check_8c2a5e439b99_14.office = .yes ∧
      e.purpose check_8c2a5e439b99_14.act = .yes ∧ outcome check_8c2a5e439b99_14 e = .yes :=
  confirmed_iff check_8c2a5e439b99_14 e
example : tests check_8c2a5e439b99_14 =
    [.confirmed, .outside, .pending, .unrelated, .pending, .notSent, .pending,
     .wrongRecipient, .pending, .wrongPurpose, .pending, .confirmed, .confirmed, .noOutcome, .confirmed, .confirmed, .sentOnly] := by rfl

/- 《福建省森林和野生动物类型自然保护区管理条例》
https://flk.npc.gov.cn/detail?id=2c90e5b9692e8253016998f59978689a
原文节选
第三十二条（节选）　保护区开展旅游活动，由保护区管理机构编制年度旅游计划，经其主管部门同意，并报省林业行政主管部门批准后方可执行。
报请批准或通过与结果记录
-/
def check_8c2a5e439b99_32 : Rule :=
  ⟨"保护区开展旅游活动，由保护区管理机构编制年度旅游计划，经其主管部门同意，并", "报", "省林业行政主管部门", "批准", .approval⟩
theorem rule_8c2a5e439b99_32 (e : Evidence) :
    review check_8c2a5e439b99_32 e = .confirmed ↔ e.scope check_8c2a5e439b99_32.context = .yes ∧ e.sameMatter = .yes ∧
      e.sent check_8c2a5e439b99_32.send = .yes ∧ e.recipient check_8c2a5e439b99_32.office = .yes ∧
      e.purpose check_8c2a5e439b99_32.act = .yes ∧ outcome check_8c2a5e439b99_32 e = .yes :=
  confirmed_iff check_8c2a5e439b99_32 e
example : tests check_8c2a5e439b99_32 =
    [.confirmed, .outside, .pending, .unrelated, .pending, .notSent, .pending,
     .wrongRecipient, .pending, .wrongPurpose, .pending, .confirmed, .confirmed, .noOutcome, .confirmed, .confirmed, .sentOnly] := by rfl

end LocalLaw.Supplement
