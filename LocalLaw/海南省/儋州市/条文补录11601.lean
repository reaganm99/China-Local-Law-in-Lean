import LocalLaw.ReferralSteps

/- 节选句中一个报送或提请环节。外部先确认主体、事项、权限、适用条件和例外。
按原词核对报送动作、接收机关和所请事项。备案只另核收件，审议审批等核办理事实，
批准通过等核肯定结果，决定和表决只核有无相应动作。仅知报出时保留后续结果未知。
期限、后续效力、其他程序和整条的履行另核。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.ReferralSteps
open LocalLaw.Conditional (Fact)

/- 《儋州市制定地方性法规条例》
https://flk.npc.gov.cn/detail?id=ff80818196802109019685adf1351fc7
原文节选
第五十一条（节选）　省人大常委会对报请批准的地方性法规提出修改意见的，由市人大法制委员会修改，经主任会议同意，提请市人大常委会审议决定。
提请决定与决定记录
-/
def check_739ad2d3b121_51 : Rule :=
  ⟨"省人大常委会对报请批准的地方性法规提出修改意见的，由市人大法制委员会修改，经主任会议同意，", "提请", "市人大常委会", "审议决定", .decision⟩
theorem rule_739ad2d3b121_51 (e : Evidence) :
    review check_739ad2d3b121_51 e = .confirmed ↔ e.scope check_739ad2d3b121_51.context = .yes ∧ e.sameMatter = .yes ∧
      e.sent check_739ad2d3b121_51.send = .yes ∧ e.recipient check_739ad2d3b121_51.office = .yes ∧
      e.purpose check_739ad2d3b121_51.act = .yes ∧ outcome check_739ad2d3b121_51 e = .yes :=
  confirmed_iff check_739ad2d3b121_51 e
example : tests check_739ad2d3b121_51 =
    [.confirmed, .outside, .pending, .unrelated, .pending, .notSent, .pending,
     .wrongRecipient, .pending, .wrongPurpose, .pending, .confirmed, .confirmed, .confirmed, .noOutcome, .confirmed, .sentOnly] := by rfl

end LocalLaw.Supplement
