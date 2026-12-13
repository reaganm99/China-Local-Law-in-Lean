import LocalLaw.ReferralSteps

/- 节选句中一个报送或提请环节。外部先确认主体、事项、权限、适用条件和例外。
按原词核对报送动作、接收机关和所请事项。备案只另核收件，审议审批等核办理事实，
批准通过等核肯定结果，决定和表决只核有无相应动作。仅知报出时保留后续结果未知。
期限、后续效力、其他程序和整条的履行另核。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.ReferralSteps
open LocalLaw.Conditional (Fact)

/- 《洛阳市城市轨道交通条例》
https://flk.npc.gov.cn/detail?id=ff80808175265dd40175f977072f2359
原文节选
第二十九条（节选）　因地质条件等特殊情况，需要调整城市轨道交通保护区范围的，由城市轨道交通经营单位提出，经市自然资源和规划、交通运输部门审核后，报市人民政府批准后公布。
报请批准或通过与结果记录
-/
def check_cbeff2c52096_29 : Rule :=
  ⟨"因地质条件等特殊情况，需要调整城市轨道交通保护区范围的，由城市轨道交通经营单位提出，经市自然资源和规划、交通运输部门审核后，", "报", "市人民政府", "批准", .approval⟩
theorem rule_cbeff2c52096_29 (e : Evidence) :
    review check_cbeff2c52096_29 e = .confirmed ↔ e.scope check_cbeff2c52096_29.context = .yes ∧ e.sameMatter = .yes ∧
      e.sent check_cbeff2c52096_29.send = .yes ∧ e.recipient check_cbeff2c52096_29.office = .yes ∧
      e.purpose check_cbeff2c52096_29.act = .yes ∧ outcome check_cbeff2c52096_29 e = .yes :=
  confirmed_iff check_cbeff2c52096_29 e
example : tests check_cbeff2c52096_29 =
    [.confirmed, .outside, .pending, .unrelated, .pending, .notSent, .pending,
     .wrongRecipient, .pending, .wrongPurpose, .pending, .confirmed, .confirmed, .noOutcome, .confirmed, .confirmed, .sentOnly] := by rfl

end LocalLaw.Supplement
