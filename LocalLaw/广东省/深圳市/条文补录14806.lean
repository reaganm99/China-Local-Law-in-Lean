import LocalLaw.ReferralSteps

/- 节选句中一个报送或提请环节。外部先确认主体、事项、权限、适用条件和例外。
按原词核对报送动作、接收机关和所请事项。备案只另核收件，审议审批等核办理事实，
批准通过等核肯定结果，决定和表决只核有无相应动作。仅知报出时保留后续结果未知。
期限、后续效力、其他程序和整条的履行另核。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.ReferralSteps
open LocalLaw.Conditional (Fact)

/- 《深圳市人民代表大会常务委员会任免国家机关工作人员条例》
https://flk.npc.gov.cn/detail?id=ff808181842c261c01855667b6736bba
原文节选
第十一条（节选）　市人大常委会决定接受辞职的，报市人民代表大会备案。
备案报送与收件事实
-/
def check_35651e14deb9_11 : Rule :=
  ⟨"市人大常委会决定接受辞职的，", "报", "市人民代表大会", "备案", .filing⟩
theorem rule_35651e14deb9_11 (e : Evidence) :
    review check_35651e14deb9_11 e = .confirmed ↔ e.scope check_35651e14deb9_11.context = .yes ∧ e.sameMatter = .yes ∧
      e.sent check_35651e14deb9_11.send = .yes ∧ e.recipient check_35651e14deb9_11.office = .yes ∧
      e.purpose check_35651e14deb9_11.act = .yes ∧ outcome check_35651e14deb9_11 e = .yes :=
  confirmed_iff check_35651e14deb9_11 e
example : tests check_35651e14deb9_11 =
    [.confirmed, .outside, .pending, .unrelated, .pending, .notSent, .pending,
     .wrongRecipient, .pending, .wrongPurpose, .pending, .noOutcome, .confirmed, .confirmed, .confirmed, .confirmed, .sentOnly] := by rfl

end LocalLaw.Supplement
