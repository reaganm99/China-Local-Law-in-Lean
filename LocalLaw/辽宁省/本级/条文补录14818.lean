import LocalLaw.ReferralSteps

/- 节选句中一个报送或提请环节。外部先确认主体、事项、权限、适用条件和例外。
按原词核对报送动作、接收机关和所请事项。备案只另核收件，审议审批等核办理事实，
批准通过等核肯定结果，决定和表决只核有无相应动作。仅知报出时保留后续结果未知。
期限、后续效力、其他程序和整条的履行另核。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.ReferralSteps
open LocalLaw.Conditional (Fact)

/- 《辽宁省实施《中华人民共和国城乡规划法》办法》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127fe2d133f4b
原文节选
第二十六条（节选）　市、县城乡规划主管部门依据市、县人民政府所在地镇的总体规划，组织编制地下空间开发和利用规划，报同级人民政府审批。
送交审议或审核与办理记录
-/
def check_13dc0411ae5a_26 : Rule :=
  ⟨"市、县城乡规划主管部门依据市、县人民政府所在地镇的总体规划，组织编制地下空间开发和利用规划，", "报", "同级人民政府", "审批", .review⟩
theorem rule_13dc0411ae5a_26 (e : Evidence) :
    review check_13dc0411ae5a_26 e = .confirmed ↔ e.scope check_13dc0411ae5a_26.context = .yes ∧ e.sameMatter = .yes ∧
      e.sent check_13dc0411ae5a_26.send = .yes ∧ e.recipient check_13dc0411ae5a_26.office = .yes ∧
      e.purpose check_13dc0411ae5a_26.act = .yes ∧ outcome check_13dc0411ae5a_26 e = .yes :=
  confirmed_iff check_13dc0411ae5a_26 e
example : tests check_13dc0411ae5a_26 =
    [.confirmed, .outside, .pending, .unrelated, .pending, .notSent, .pending,
     .wrongRecipient, .pending, .wrongPurpose, .pending, .confirmed, .noOutcome, .confirmed, .confirmed, .confirmed, .sentOnly] := by rfl

end LocalLaw.Supplement
