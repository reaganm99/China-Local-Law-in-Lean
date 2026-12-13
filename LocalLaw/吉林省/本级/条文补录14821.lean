import LocalLaw.ReferralSteps

/- 节选句中一个报送或提请环节。外部先确认主体、事项、权限、适用条件和例外。
按原词核对报送动作、接收机关和所请事项。备案只另核收件，审议审批等核办理事实，
批准通过等核肯定结果，决定和表决只核有无相应动作。仅知报出时保留后续结果未知。
期限、后续效力、其他程序和整条的履行另核。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.ReferralSteps
open LocalLaw.Conditional (Fact)

/- 《吉林省实施《中华人民共和国水法》办法》
https://flk.npc.gov.cn/detail?id=2c90e5ba6a291d8f016c69c10fed381f
原文节选
第三十一条（节选）　县级以上人民政府水行政主管部门应当组织相关部门按照职责分工指导和监督计划用水、节约用水工作；组织有关部门编制本行政区域节约用水规划，报同级人民政府批准后组织实施。
报请批准或通过与结果记录
-/
def check_417957edae3a_31 : Rule :=
  ⟨"县级以上人民政府水行政主管部门应当组织相关部门按照职责分工指导和监督计划用水、节约用水工作；组织有关部门编制本行政区域节约用水规划，", "报", "同级人民政府", "批准", .approval⟩
theorem rule_417957edae3a_31 (e : Evidence) :
    review check_417957edae3a_31 e = .confirmed ↔ e.scope check_417957edae3a_31.context = .yes ∧ e.sameMatter = .yes ∧
      e.sent check_417957edae3a_31.send = .yes ∧ e.recipient check_417957edae3a_31.office = .yes ∧
      e.purpose check_417957edae3a_31.act = .yes ∧ outcome check_417957edae3a_31 e = .yes :=
  confirmed_iff check_417957edae3a_31 e
example : tests check_417957edae3a_31 =
    [.confirmed, .outside, .pending, .unrelated, .pending, .notSent, .pending,
     .wrongRecipient, .pending, .wrongPurpose, .pending, .confirmed, .confirmed, .noOutcome, .confirmed, .confirmed, .sentOnly] := by rfl

end LocalLaw.Supplement
