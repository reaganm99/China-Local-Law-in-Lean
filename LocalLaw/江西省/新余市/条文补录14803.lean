import LocalLaw.ReferralSteps

/- 节选句中一个报送或提请环节。外部先确认主体、事项、权限、适用条件和例外。
按原词核对报送动作、接收机关和所请事项。备案只另核收件，审议审批等核办理事实，
批准通过等核肯定结果，决定和表决只核有无相应动作。仅知报出时保留后续结果未知。
期限、后续效力、其他程序和整条的履行另核。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.ReferralSteps
open LocalLaw.Conditional (Fact)

/- 《新余市立法条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127efe4022fb3
原文节选
第五十四条（节选）　市人民代表大会常务委员会作出的地方性法规解释，报请省人民代表大会常务委员会批准后生效。
报请批准或通过与结果记录
-/
def check_f74f5f7998ea_54 : Rule :=
  ⟨"市人民代表大会常务委员会作出的地方性法规解释，", "报请", "省人民代表大会常务委员会", "批准", .approval⟩
theorem rule_f74f5f7998ea_54 (e : Evidence) :
    review check_f74f5f7998ea_54 e = .confirmed ↔ e.scope check_f74f5f7998ea_54.context = .yes ∧ e.sameMatter = .yes ∧
      e.sent check_f74f5f7998ea_54.send = .yes ∧ e.recipient check_f74f5f7998ea_54.office = .yes ∧
      e.purpose check_f74f5f7998ea_54.act = .yes ∧ outcome check_f74f5f7998ea_54 e = .yes :=
  confirmed_iff check_f74f5f7998ea_54 e
example : tests check_f74f5f7998ea_54 =
    [.confirmed, .outside, .pending, .unrelated, .pending, .notSent, .pending,
     .wrongRecipient, .pending, .wrongPurpose, .pending, .confirmed, .confirmed, .noOutcome, .confirmed, .confirmed, .sentOnly] := by rfl

end LocalLaw.Supplement
