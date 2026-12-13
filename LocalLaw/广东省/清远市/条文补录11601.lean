import LocalLaw.ReferralSteps

/- 节选句中一个报送或提请环节。外部先确认主体、事项、权限、适用条件和例外。
按原词核对报送动作、接收机关和所请事项。备案只另核收件，审议审批等核办理事实，
批准通过等核肯定结果，决定和表决只核有无相应动作。仅知报出时保留后续结果未知。
期限、后续效力、其他程序和整条的履行另核。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.ReferralSteps
open LocalLaw.Conditional (Fact)

/- 《清远市传统村落保护条例》
https://flk.npc.gov.cn/detail?id=ff808181971b86bf0197ab5f60c73570
原文节选
第七条（节选）　传统村落所在地县（市、区）人民政府应当自传统村落名录公布之日起两年内组织编制传统村落保护发展规划，经市人民政府住房城乡建设主管部门技术审查后，报市人民政府批准。
报请批准或通过与结果记录
-/
def check_67f62a34b363_7 : Rule :=
  ⟨"传统村落所在地县（市、区）人民政府应当自传统村落名录公布之日起两年内组织编制传统村落保护发展规划，经市人民政府住房城乡建设主管部门技术审查后，", "报", "市人民政府", "批准", .approval⟩
theorem rule_67f62a34b363_7 (e : Evidence) :
    review check_67f62a34b363_7 e = .confirmed ↔ e.scope check_67f62a34b363_7.context = .yes ∧ e.sameMatter = .yes ∧
      e.sent check_67f62a34b363_7.send = .yes ∧ e.recipient check_67f62a34b363_7.office = .yes ∧
      e.purpose check_67f62a34b363_7.act = .yes ∧ outcome check_67f62a34b363_7 e = .yes :=
  confirmed_iff check_67f62a34b363_7 e
example : tests check_67f62a34b363_7 =
    [.confirmed, .outside, .pending, .unrelated, .pending, .notSent, .pending,
     .wrongRecipient, .pending, .wrongPurpose, .pending, .confirmed, .confirmed, .noOutcome, .confirmed, .confirmed, .sentOnly] := by rfl

end LocalLaw.Supplement
