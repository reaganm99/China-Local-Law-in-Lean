import LocalLaw.ReferralSteps

/- 节选句中一个报送或提请环节。外部先确认主体、事项、权限、适用条件和例外。
按原词核对报送动作、接收机关和所请事项。备案只另核收件，审议审批等核办理事实，
批准通过等核肯定结果，决定和表决只核有无相应动作。仅知报出时保留后续结果未知。
期限、后续效力、其他程序和整条的履行另核。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.ReferralSteps
open LocalLaw.Conditional (Fact)

/- 《珠海市社会保险基金监督条例》
https://flk.npc.gov.cn/detail?id=4028abcc6127779301612854232913ac
原文节选
第十八条（节选）　社会保险基金监督委员会由职能部门代表、工会代表、缴费单位代表、被保险人代表和有关专家代表组成，办公室设在社会保险行政部门；活动方式由章程规定，其章程应当报市人民政府批准。
报请批准或通过与结果记录
-/
def check_dca747e4086d_18 : Rule :=
  ⟨"社会保险基金监督委员会由职能部门代表、工会代表、缴费单位代表、被保险人代表和有关专家代表组成，办公室设在社会保险行政部门；活动方式由章程规定，其章程应当", "报", "市人民政府", "批准", .approval⟩
theorem rule_dca747e4086d_18 (e : Evidence) :
    review check_dca747e4086d_18 e = .confirmed ↔ e.scope check_dca747e4086d_18.context = .yes ∧ e.sameMatter = .yes ∧
      e.sent check_dca747e4086d_18.send = .yes ∧ e.recipient check_dca747e4086d_18.office = .yes ∧
      e.purpose check_dca747e4086d_18.act = .yes ∧ outcome check_dca747e4086d_18 e = .yes :=
  confirmed_iff check_dca747e4086d_18 e
example : tests check_dca747e4086d_18 =
    [.confirmed, .outside, .pending, .unrelated, .pending, .notSent, .pending,
     .wrongRecipient, .pending, .wrongPurpose, .pending, .confirmed, .confirmed, .noOutcome, .confirmed, .confirmed, .sentOnly] := by rfl

end LocalLaw.Supplement
