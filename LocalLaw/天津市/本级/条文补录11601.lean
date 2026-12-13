import LocalLaw.ReferralSteps

/- 节选句中一个报送或提请环节。外部先确认主体、事项、权限、适用条件和例外。
按原词核对报送动作、接收机关和所请事项。备案只另核收件，审议审批等核办理事实，
批准通过等核肯定结果，决定和表决只核有无相应动作。仅知报出时保留后续结果未知。
期限、后续效力、其他程序和整条的履行另核。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.ReferralSteps
open LocalLaw.Conditional (Fact)

/- 《天津市实施《中华人民共和国村民委员会组织法》办法》
https://flk.npc.gov.cn/detail?id=ff8080816eb1afb8016eba96f55868ac
原文节选
第三条（节选）　村民委员会的设立、撤销、范围调整，由乡、民族乡、镇的人民政府提出，经村民会议讨论同意，报区人民政府批准。
报请批准或通过与结果记录
-/
def check_0cb8576f97a7_3 : Rule :=
  ⟨"村民委员会的设立、撤销、范围调整，由乡、民族乡、镇的人民政府提出，经村民会议讨论同意，", "报", "区人民政府", "批准", .approval⟩
theorem rule_0cb8576f97a7_3 (e : Evidence) :
    review check_0cb8576f97a7_3 e = .confirmed ↔ e.scope check_0cb8576f97a7_3.context = .yes ∧ e.sameMatter = .yes ∧
      e.sent check_0cb8576f97a7_3.send = .yes ∧ e.recipient check_0cb8576f97a7_3.office = .yes ∧
      e.purpose check_0cb8576f97a7_3.act = .yes ∧ outcome check_0cb8576f97a7_3 e = .yes :=
  confirmed_iff check_0cb8576f97a7_3 e
example : tests check_0cb8576f97a7_3 =
    [.confirmed, .outside, .pending, .unrelated, .pending, .notSent, .pending,
     .wrongRecipient, .pending, .wrongPurpose, .pending, .confirmed, .confirmed, .noOutcome, .confirmed, .confirmed, .sentOnly] := by rfl

end LocalLaw.Supplement
