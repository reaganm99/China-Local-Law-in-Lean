import LocalLaw.ReferralSteps

/- 节选句中一个报送或提请环节。外部先确认主体、事项、权限、适用条件和例外。
按原词核对报送动作、接收机关和所请事项。备案只另核收件，审议审批等核办理事实，
批准通过等核肯定结果，决定和表决只核有无相应动作。仅知报出时保留后续结果未知。
期限、后续效力、其他程序和整条的履行另核。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.ReferralSteps
open LocalLaw.Conditional (Fact)

/- 《汕尾市革命老区红色资源保护条例》
https://flk.npc.gov.cn/detail?id=ff80808174915f360174a055fb0e084e
原文节选
第十二条（节选）　因不可抗力导致红色资源灭失、损毁，或者因法定事由需要对红色资源保护名录进行调整的，由县级人民政府提出调整意见，经市文化行政主管部门组织专家论证、社会公示等程序，报市人民政府批准后予以调整。
报请批准或通过与结果记录
-/
def check_af3e5da15d36_12 : Rule :=
  ⟨"因不可抗力导致红色资源灭失、损毁，或者因法定事由需要对红色资源保护名录进行调整的，由县级人民政府提出调整意见，经市文化行政主管部门组织专家论证、社会公示等程序，", "报", "市人民政府", "批准", .approval⟩
theorem rule_af3e5da15d36_12 (e : Evidence) :
    review check_af3e5da15d36_12 e = .confirmed ↔ e.scope check_af3e5da15d36_12.context = .yes ∧ e.sameMatter = .yes ∧
      e.sent check_af3e5da15d36_12.send = .yes ∧ e.recipient check_af3e5da15d36_12.office = .yes ∧
      e.purpose check_af3e5da15d36_12.act = .yes ∧ outcome check_af3e5da15d36_12 e = .yes :=
  confirmed_iff check_af3e5da15d36_12 e
example : tests check_af3e5da15d36_12 =
    [.confirmed, .outside, .pending, .unrelated, .pending, .notSent, .pending,
     .wrongRecipient, .pending, .wrongPurpose, .pending, .confirmed, .confirmed, .noOutcome, .confirmed, .confirmed, .sentOnly] := by rfl

end LocalLaw.Supplement
