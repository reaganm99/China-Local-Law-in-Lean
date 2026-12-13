import LocalLaw.ReferralSteps

/- 节选句中一个报送或提请环节。外部先确认主体、事项、权限、适用条件和例外。
按原词核对报送动作、接收机关和所请事项。备案只另核收件，审议审批等核办理事实，
批准通过等核肯定结果，决定和表决只核有无相应动作。仅知报出时保留后续结果未知。
期限、后续效力、其他程序和整条的履行另核。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.ReferralSteps
open LocalLaw.Conditional (Fact)

/- 《沈阳市地上不可移动文物和地下文物保护条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127efc7e42f95
原文节选
第七条（节选）　经依法批准，由市或者区、县（市）文物行政部门和规划行政部门在本级文物保护单位的周围划出建设控制地带，报本级人民政府批准，并予以公布。
报请批准或通过与结果记录
-/
def check_37542dca459f_7 : Rule :=
  ⟨"经依法批准，由市或者区、县（市）文物行政部门和规划行政部门在本级文物保护单位的周围划出建设控制地带，", "报", "本级人民政府", "批准", .approval⟩
theorem rule_37542dca459f_7 (e : Evidence) :
    review check_37542dca459f_7 e = .confirmed ↔ e.scope check_37542dca459f_7.context = .yes ∧ e.sameMatter = .yes ∧
      e.sent check_37542dca459f_7.send = .yes ∧ e.recipient check_37542dca459f_7.office = .yes ∧
      e.purpose check_37542dca459f_7.act = .yes ∧ outcome check_37542dca459f_7 e = .yes :=
  confirmed_iff check_37542dca459f_7 e
example : tests check_37542dca459f_7 =
    [.confirmed, .outside, .pending, .unrelated, .pending, .notSent, .pending,
     .wrongRecipient, .pending, .wrongPurpose, .pending, .confirmed, .confirmed, .noOutcome, .confirmed, .confirmed, .sentOnly] := by rfl

end LocalLaw.Supplement
