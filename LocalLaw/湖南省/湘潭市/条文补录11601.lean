import LocalLaw.ReferralSteps

/- 节选句中一个报送或提请环节。外部先确认主体、事项、权限、适用条件和例外。
按原词核对报送动作、接收机关和所请事项。备案只另核收件，审议审批等核办理事实，
批准通过等核肯定结果，决定和表决只核有无相应动作。仅知报出时保留后续结果未知。
期限、后续效力、其他程序和整条的履行另核。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.ReferralSteps
open LocalLaw.Conditional (Fact)

/- 《湘潭市文明行为促进条例》
https://flk.npc.gov.cn/detail?id=ff808181a1cf065401a1ed69375c764c
原文节选
第二十条（节选）　市人民政府根据社会文明促进工作需要，决定将其他不文明行为列入重点治理的，适用本条例相关规定，并报市人民代表大会常务委员会备案。
备案报送与收件事实
-/
def check_d06fbeb054ee_20 : Rule :=
  ⟨"市人民政府根据社会文明促进工作需要，决定将其他不文明行为列入重点治理的，适用本条例相关规定，并", "报", "市人民代表大会常务委员会", "备案", .filing⟩
theorem rule_d06fbeb054ee_20 (e : Evidence) :
    review check_d06fbeb054ee_20 e = .confirmed ↔ e.scope check_d06fbeb054ee_20.context = .yes ∧ e.sameMatter = .yes ∧
      e.sent check_d06fbeb054ee_20.send = .yes ∧ e.recipient check_d06fbeb054ee_20.office = .yes ∧
      e.purpose check_d06fbeb054ee_20.act = .yes ∧ outcome check_d06fbeb054ee_20 e = .yes :=
  confirmed_iff check_d06fbeb054ee_20 e
example : tests check_d06fbeb054ee_20 =
    [.confirmed, .outside, .pending, .unrelated, .pending, .notSent, .pending,
     .wrongRecipient, .pending, .wrongPurpose, .pending, .noOutcome, .confirmed, .confirmed, .confirmed, .confirmed, .sentOnly] := by rfl

end LocalLaw.Supplement
