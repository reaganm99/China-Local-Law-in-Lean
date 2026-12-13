import LocalLaw.ReferralSteps

/- 节选句中一个报送或提请环节。外部先确认主体、事项、权限、适用条件和例外。
按原词核对报送动作、接收机关和所请事项。备案只另核收件，审议审批等核办理事实，
批准通过等核肯定结果，决定和表决只核有无相应动作。仅知报出时保留后续结果未知。
期限、后续效力、其他程序和整条的履行另核。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.ReferralSteps
open LocalLaw.Conditional (Fact)

/- 《齐云山风景名胜区保护管理条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54a6401a08a6cc4bf3a59
原文节选
第八条（节选）　风景区内因景点开发、工程建设、林木抚育更新或教学、科研等，需要砍伐少量非珍贵林木或采集物种标本的，应当经管委会审核同意后，依法报县级以上人民政府林业行政主管部门批准。
报请批准或通过与结果记录
-/
def check_cd4986b2bce7_8 : Rule :=
  ⟨"风景区内因景点开发、工程建设、林木抚育更新或教学、科研等，需要砍伐少量非珍贵林木或采集物种标本的，应当经管委会审核同意后，依法", "报", "县级以上人民政府林业行政主管部门", "批准", .approval⟩
theorem rule_cd4986b2bce7_8 (e : Evidence) :
    review check_cd4986b2bce7_8 e = .confirmed ↔ e.scope check_cd4986b2bce7_8.context = .yes ∧ e.sameMatter = .yes ∧
      e.sent check_cd4986b2bce7_8.send = .yes ∧ e.recipient check_cd4986b2bce7_8.office = .yes ∧
      e.purpose check_cd4986b2bce7_8.act = .yes ∧ outcome check_cd4986b2bce7_8 e = .yes :=
  confirmed_iff check_cd4986b2bce7_8 e
example : tests check_cd4986b2bce7_8 =
    [.confirmed, .outside, .pending, .unrelated, .pending, .notSent, .pending,
     .wrongRecipient, .pending, .wrongPurpose, .pending, .confirmed, .confirmed, .noOutcome, .confirmed, .confirmed, .sentOnly] := by rfl

end LocalLaw.Supplement
