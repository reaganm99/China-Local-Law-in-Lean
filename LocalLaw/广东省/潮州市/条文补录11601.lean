import LocalLaw.ReferralSteps

/- 节选句中一个报送或提请环节。外部先确认主体、事项、权限、适用条件和例外。
按原词核对报送动作、接收机关和所请事项。备案只另核收件，审议审批等核办理事实，
批准通过等核肯定结果，决定和表决只核有无相应动作。仅知报出时保留后续结果未知。
期限、后续效力、其他程序和整条的履行另核。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.ReferralSteps
open LocalLaw.Conditional (Fact)

/- 《潮州市历史文化名城保护条例》
https://flk.npc.gov.cn/detail?id=ff808181a1cf065401a21039c7b17ebb
原文节选
第二十六条（节选）　因不可抗力导致保护对象灭失、损毁，或者因法定事由需要对保护名录进行调整的，由各类保护对象主管部门会同市文物主管部门提出意见，经历史文化名城保护专家库专家论证、社会公示等程序，报市人民政府批准后予以调整。
报请批准或通过与结果记录
-/
def check_c36883064121_26 : Rule :=
  ⟨"因不可抗力导致保护对象灭失、损毁，或者因法定事由需要对保护名录进行调整的，由各类保护对象主管部门会同市文物主管部门提出意见，经历史文化名城保护专家库专家论证、社会公示等程序，", "报", "市人民政府", "批准", .approval⟩
theorem rule_c36883064121_26 (e : Evidence) :
    review check_c36883064121_26 e = .confirmed ↔ e.scope check_c36883064121_26.context = .yes ∧ e.sameMatter = .yes ∧
      e.sent check_c36883064121_26.send = .yes ∧ e.recipient check_c36883064121_26.office = .yes ∧
      e.purpose check_c36883064121_26.act = .yes ∧ outcome check_c36883064121_26 e = .yes :=
  confirmed_iff check_c36883064121_26 e
example : tests check_c36883064121_26 =
    [.confirmed, .outside, .pending, .unrelated, .pending, .notSent, .pending,
     .wrongRecipient, .pending, .wrongPurpose, .pending, .confirmed, .confirmed, .noOutcome, .confirmed, .confirmed, .sentOnly] := by rfl

end LocalLaw.Supplement
