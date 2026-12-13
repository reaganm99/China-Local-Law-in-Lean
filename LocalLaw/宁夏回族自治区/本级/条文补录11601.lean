import LocalLaw.ReferralSteps

/- 节选句中一个报送或提请环节。外部先确认主体、事项、权限、适用条件和例外。
按原词核对报送动作、接收机关和所请事项。备案只另核收件，审议审批等核办理事实，
批准通过等核肯定结果，决定和表决只核有无相应动作。仅知报出时保留后续结果未知。
期限、后续效力、其他程序和整条的履行另核。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.ReferralSteps
open LocalLaw.Conditional (Fact)

/- 《宁夏回族自治区人民代表大会议事规则》
https://flk.npc.gov.cn/detail?id=ff8081819c46fcc5019cb2c40a22550d
原文节选
第十六条（节选）　议案审查委员会由主任委员、副主任委员和委员若干人组成，人选由自治区人民代表大会常务委员会在代表中提名，提请预备会议表决通过。
报请批准或通过与结果记录
-/
def check_86c365e18969_16 : Rule :=
  ⟨"议案审查委员会由主任委员、副主任委员和委员若干人组成，人选由自治区人民代表大会常务委员会在代表中提名，", "提请", "预备会议", "表决通过", .approval⟩
theorem rule_86c365e18969_16 (e : Evidence) :
    review check_86c365e18969_16 e = .confirmed ↔ e.scope check_86c365e18969_16.context = .yes ∧ e.sameMatter = .yes ∧
      e.sent check_86c365e18969_16.send = .yes ∧ e.recipient check_86c365e18969_16.office = .yes ∧
      e.purpose check_86c365e18969_16.act = .yes ∧ outcome check_86c365e18969_16 e = .yes :=
  confirmed_iff check_86c365e18969_16 e
example : tests check_86c365e18969_16 =
    [.confirmed, .outside, .pending, .unrelated, .pending, .notSent, .pending,
     .wrongRecipient, .pending, .wrongPurpose, .pending, .confirmed, .confirmed, .noOutcome, .confirmed, .confirmed, .sentOnly] := by rfl

end LocalLaw.Supplement
