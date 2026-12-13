import LocalLaw.ReferralSteps

/- 节选句中一个报送或提请环节。外部先确认主体、事项、权限、适用条件和例外。
按原词核对报送动作、接收机关和所请事项。备案只另核收件，审议审批等核办理事实，
批准通过等核肯定结果，决定和表决只核有无相应动作。仅知报出时保留后续结果未知。
期限、后续效力、其他程序和整条的履行另核。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.ReferralSteps
open LocalLaw.Conditional (Fact)

/- 《丹东市人民代表大会议事规则》
https://flk.npc.gov.cn/detail?id=ff8081819e20aae5019e39049da04399
原文节选
第四十条（节选）　改变或者撤销市人民代表大会常务委员会关于预算、决算的不适当的决议，撤销市人民政府关于预算、决算的不适当的决定和命令，交由各代表团审议后，提请大会全体会议表决。
交付表决与表决记录
-/
def check_62d3c5eccecc_40 : Rule :=
  ⟨"改变或者撤销市人民代表大会常务委员会关于预算、决算的不适当的决议，撤销市人民政府关于预算、决算的不适当的决定和命令，交由各代表团审议后，", "提请", "大会全体会议", "表决", .vote⟩
theorem rule_62d3c5eccecc_40 (e : Evidence) :
    review check_62d3c5eccecc_40 e = .confirmed ↔ e.scope check_62d3c5eccecc_40.context = .yes ∧ e.sameMatter = .yes ∧
      e.sent check_62d3c5eccecc_40.send = .yes ∧ e.recipient check_62d3c5eccecc_40.office = .yes ∧
      e.purpose check_62d3c5eccecc_40.act = .yes ∧ outcome check_62d3c5eccecc_40 e = .yes :=
  confirmed_iff check_62d3c5eccecc_40 e
example : tests check_62d3c5eccecc_40 =
    [.confirmed, .outside, .pending, .unrelated, .pending, .notSent, .pending,
     .wrongRecipient, .pending, .wrongPurpose, .pending, .confirmed, .confirmed, .confirmed, .confirmed, .noOutcome, .sentOnly] := by rfl

end LocalLaw.Supplement
