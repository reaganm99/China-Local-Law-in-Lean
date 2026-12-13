import LocalLaw.ReferralSteps

/- 节选句中一个报送或提请环节。外部先确认主体、事项、权限、适用条件和例外。
按原词核对报送动作、接收机关和所请事项。备案只另核收件，审议审批等核办理事实，
批准通过等核肯定结果，决定和表决只核有无相应动作。仅知报出时保留后续结果未知。
期限、后续效力、其他程序和整条的履行另核。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.ReferralSteps
open LocalLaw.Conditional (Fact)

/- 《河南省湿地保护条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54ab801a040de5e004692
原文节选
第二十条（节选）　省级湿地公园的建立由所在地湿地主管部门提出，报省林业部门批准。
报请批准或通过与结果记录
-/
def check_759913f3cad4_20 : Rule :=
  ⟨"省级湿地公园的建立由所在地湿地主管部门提出，", "报", "省林业部门", "批准", .approval⟩
theorem rule_759913f3cad4_20 (e : Evidence) :
    review check_759913f3cad4_20 e = .confirmed ↔ e.scope check_759913f3cad4_20.context = .yes ∧ e.sameMatter = .yes ∧
      e.sent check_759913f3cad4_20.send = .yes ∧ e.recipient check_759913f3cad4_20.office = .yes ∧
      e.purpose check_759913f3cad4_20.act = .yes ∧ outcome check_759913f3cad4_20 e = .yes :=
  confirmed_iff check_759913f3cad4_20 e
example : tests check_759913f3cad4_20 =
    [.confirmed, .outside, .pending, .unrelated, .pending, .notSent, .pending,
     .wrongRecipient, .pending, .wrongPurpose, .pending, .confirmed, .confirmed, .noOutcome, .confirmed, .confirmed, .sentOnly] := by rfl

end LocalLaw.Supplement
