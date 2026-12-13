import LocalLaw.ReferralSteps

/- 节选句中一个报送或提请环节。外部先确认主体、事项、权限、适用条件和例外。
按原词核对报送动作、接收机关和所请事项。备案只另核收件，审议审批等核办理事实，
批准通过等核肯定结果，决定和表决只核有无相应动作。仅知报出时保留后续结果未知。
期限、后续效力、其他程序和整条的履行另核。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.ReferralSteps
open LocalLaw.Conditional (Fact)

/- 《黑龙江省失业保险条例》
https://flk.npc.gov.cn/detail?id=ff8080816eb1afb8016ec06dec9d7c7b
原文节选
第十六条（节选）　失业保险基金收支的预算、决算，按照统筹范围，由社会保险经办机构编制，经同级劳动保障行政部门复核，同级财政部门审核，报同级人民政府审批。
送交审议或审核与办理记录
-/
def check_fe251720b6fc_16 : Rule :=
  ⟨"失业保险基金收支的预算、决算，按照统筹范围，由社会保险经办机构编制，经同级劳动保障行政部门复核，同级财政部门审核，", "报", "同级人民政府", "审批", .review⟩
theorem rule_fe251720b6fc_16 (e : Evidence) :
    review check_fe251720b6fc_16 e = .confirmed ↔ e.scope check_fe251720b6fc_16.context = .yes ∧ e.sameMatter = .yes ∧
      e.sent check_fe251720b6fc_16.send = .yes ∧ e.recipient check_fe251720b6fc_16.office = .yes ∧
      e.purpose check_fe251720b6fc_16.act = .yes ∧ outcome check_fe251720b6fc_16 e = .yes :=
  confirmed_iff check_fe251720b6fc_16 e
example : tests check_fe251720b6fc_16 =
    [.confirmed, .outside, .pending, .unrelated, .pending, .notSent, .pending,
     .wrongRecipient, .pending, .wrongPurpose, .pending, .confirmed, .noOutcome, .confirmed, .confirmed, .confirmed, .sentOnly] := by rfl

/- 《黑龙江省文物管理条例》
https://flk.npc.gov.cn/detail?id=ff8080816eb1afb8016ec0b4bd310b09
原文节选
第七条（节选）　各级文物管理机构或文化管理部门应选择本辖区内的有历史、艺术、科学价值的文物，报该级人民政府核定公布为该级文物保护单位，并报上一级人民政府备案。
备案报送与收件事实
-/
def check_68dcd8146f67_7 : Rule :=
  ⟨"各级文物管理机构或文化管理部门应选择本辖区内的有历史、艺术、科学价值的文物，报该级人民政府核定公布为该级文物保护单位，并", "报", "上一级人民政府", "备案", .filing⟩
theorem rule_68dcd8146f67_7 (e : Evidence) :
    review check_68dcd8146f67_7 e = .confirmed ↔ e.scope check_68dcd8146f67_7.context = .yes ∧ e.sameMatter = .yes ∧
      e.sent check_68dcd8146f67_7.send = .yes ∧ e.recipient check_68dcd8146f67_7.office = .yes ∧
      e.purpose check_68dcd8146f67_7.act = .yes ∧ outcome check_68dcd8146f67_7 e = .yes :=
  confirmed_iff check_68dcd8146f67_7 e
example : tests check_68dcd8146f67_7 =
    [.confirmed, .outside, .pending, .unrelated, .pending, .notSent, .pending,
     .wrongRecipient, .pending, .wrongPurpose, .pending, .noOutcome, .confirmed, .confirmed, .confirmed, .confirmed, .sentOnly] := by rfl

end LocalLaw.Supplement
