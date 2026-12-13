import LocalLaw.ReferralSteps

/- 节选句中一个报送或提请环节。外部先确认主体、事项、权限、适用条件和例外。
按原词核对报送动作、接收机关和所请事项。备案只另核收件，审议审批等核办理事实，
批准通过等核肯定结果，决定和表决只核有无相应动作。仅知报出时保留后续结果未知。
期限、后续效力、其他程序和整条的履行另核。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.ReferralSteps
open LocalLaw.Conditional (Fact)

/- 《防城港市防城江流域水环境保护条例》
https://flk.npc.gov.cn/detail?id=ff8081817cdb024e017cde363bb00ee4
原文节选
第十三条（节选）　具体划定范围由市生态环境主管部门会同有关部门提出方案，报市人民政府批准并向社会公布。
报请批准或通过与结果记录
-/
def check_dd01acd33b9b_13 : Rule :=
  ⟨"具体划定范围由市生态环境主管部门会同有关部门提出方案，", "报", "市人民政府", "批准", .approval⟩
theorem rule_dd01acd33b9b_13 (e : Evidence) :
    review check_dd01acd33b9b_13 e = .confirmed ↔ e.scope check_dd01acd33b9b_13.context = .yes ∧ e.sameMatter = .yes ∧
      e.sent check_dd01acd33b9b_13.send = .yes ∧ e.recipient check_dd01acd33b9b_13.office = .yes ∧
      e.purpose check_dd01acd33b9b_13.act = .yes ∧ outcome check_dd01acd33b9b_13 e = .yes :=
  confirmed_iff check_dd01acd33b9b_13 e
example : tests check_dd01acd33b9b_13 =
    [.confirmed, .outside, .pending, .unrelated, .pending, .notSent, .pending,
     .wrongRecipient, .pending, .wrongPurpose, .pending, .confirmed, .confirmed, .noOutcome, .confirmed, .confirmed, .sentOnly] := by rfl

end LocalLaw.Supplement
