import LocalLaw.ReferralSteps

/- 节选句中一个报送或提请环节。外部先确认主体、事项、权限、适用条件和例外。
按原词核对报送动作、接收机关和所请事项。备案只另核收件，审议审批等核办理事实，
批准通过等核肯定结果，决定和表决只核有无相应动作。仅知报出时保留后续结果未知。
期限、后续效力、其他程序和整条的履行另核。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.ReferralSteps
open LocalLaw.Conditional (Fact)

/- 《济宁市烟花爆竹燃放管理条例》
https://flk.npc.gov.cn/detail?id=ff808081736ba7420174422bdb0b00d9
原文节选
第十一条（节选）　市人民政府根据本市实际，可以对第一款规定的区域予以调整，向社会公布，并报市人大常委会备案。
备案报送与收件事实
-/
def check_99903a929475_11 : Rule :=
  ⟨"市人民政府根据本市实际，可以对第一款规定的区域予以调整，向社会公布，并", "报", "市人大常委会", "备案", .filing⟩
theorem rule_99903a929475_11 (e : Evidence) :
    review check_99903a929475_11 e = .confirmed ↔ e.scope check_99903a929475_11.context = .yes ∧ e.sameMatter = .yes ∧
      e.sent check_99903a929475_11.send = .yes ∧ e.recipient check_99903a929475_11.office = .yes ∧
      e.purpose check_99903a929475_11.act = .yes ∧ outcome check_99903a929475_11 e = .yes :=
  confirmed_iff check_99903a929475_11 e
example : tests check_99903a929475_11 =
    [.confirmed, .outside, .pending, .unrelated, .pending, .notSent, .pending,
     .wrongRecipient, .pending, .wrongPurpose, .pending, .noOutcome, .confirmed, .confirmed, .confirmed, .confirmed, .sentOnly] := by rfl

end LocalLaw.Supplement
