import LocalLaw.ReferralSteps

/- 节选句中一个报送或提请环节。外部先确认主体、事项、权限、适用条件和例外。
按原词核对报送动作、接收机关和所请事项。备案只另核收件，审议审批等核办理事实，
批准通过等核肯定结果，决定和表决只核有无相应动作。仅知报出时保留后续结果未知。
期限、后续效力、其他程序和整条的履行另核。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.ReferralSteps
open LocalLaw.Conditional (Fact)

/- 《昆明市城市轨道交通管理条例》
https://flk.npc.gov.cn/detail?id=2c90e5b965c6ae13016680f168330583
原文节选
第四十一条（节选）　因地质条件或者其他特殊情况，需要扩大城市轨道交通控制保护区和特别保护区范围的，由城市轨道交通建设经营单位提出方案，经市规划、住房城乡建设、交通运输行政管理部门组织审核，报市人民政府批准。
报请批准或通过与结果记录
-/
def check_9fe057337e06_41 : Rule :=
  ⟨"因地质条件或者其他特殊情况，需要扩大城市轨道交通控制保护区和特别保护区范围的，由城市轨道交通建设经营单位提出方案，经市规划、住房城乡建设、交通运输行政管理部门组织审核，", "报", "市人民政府", "批准", .approval⟩
theorem rule_9fe057337e06_41 (e : Evidence) :
    review check_9fe057337e06_41 e = .confirmed ↔ e.scope check_9fe057337e06_41.context = .yes ∧ e.sameMatter = .yes ∧
      e.sent check_9fe057337e06_41.send = .yes ∧ e.recipient check_9fe057337e06_41.office = .yes ∧
      e.purpose check_9fe057337e06_41.act = .yes ∧ outcome check_9fe057337e06_41 e = .yes :=
  confirmed_iff check_9fe057337e06_41 e
example : tests check_9fe057337e06_41 =
    [.confirmed, .outside, .pending, .unrelated, .pending, .notSent, .pending,
     .wrongRecipient, .pending, .wrongPurpose, .pending, .confirmed, .confirmed, .noOutcome, .confirmed, .confirmed, .sentOnly] := by rfl

end LocalLaw.Supplement
