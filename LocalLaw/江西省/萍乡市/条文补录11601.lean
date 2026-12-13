import LocalLaw.ReferralSteps

/- 节选句中一个报送或提请环节。外部先确认主体、事项、权限、适用条件和例外。
按原词核对报送动作、接收机关和所请事项。备案只另核收件，审议审批等核办理事实，
批准通过等核肯定结果，决定和表决只核有无相应动作。仅知报出时保留后续结果未知。
期限、后续效力、其他程序和整条的履行另核。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.ReferralSteps
open LocalLaw.Conditional (Fact)

/- 《萍乡市城市市容和环境卫生管理条例》
https://flk.npc.gov.cn/detail?id=2c90e5ba6a291d8f016b0170b50c14ad
原文节选
第二十六条（节选）　因城市建设需要必须拆除环境卫生设施的，建设单位应当报市容环境卫生主管部门批准。
报请批准或通过与结果记录
-/
def check_8af785fc3947_26 : Rule :=
  ⟨"因城市建设需要必须拆除环境卫生设施的，建设单位应当", "报", "市容环境卫生主管部门", "批准", .approval⟩
theorem rule_8af785fc3947_26 (e : Evidence) :
    review check_8af785fc3947_26 e = .confirmed ↔ e.scope check_8af785fc3947_26.context = .yes ∧ e.sameMatter = .yes ∧
      e.sent check_8af785fc3947_26.send = .yes ∧ e.recipient check_8af785fc3947_26.office = .yes ∧
      e.purpose check_8af785fc3947_26.act = .yes ∧ outcome check_8af785fc3947_26 e = .yes :=
  confirmed_iff check_8af785fc3947_26 e
example : tests check_8af785fc3947_26 =
    [.confirmed, .outside, .pending, .unrelated, .pending, .notSent, .pending,
     .wrongRecipient, .pending, .wrongPurpose, .pending, .confirmed, .confirmed, .noOutcome, .confirmed, .confirmed, .sentOnly] := by rfl

end LocalLaw.Supplement
