import LocalLaw.ReferralSteps

/- 节选句中一个报送或提请环节。外部先确认主体、事项、权限、适用条件和例外。
按原词核对报送动作、接收机关和所请事项。备案只另核收件，审议审批等核办理事实，
批准通过等核肯定结果，决定和表决只核有无相应动作。仅知报出时保留后续结果未知。
期限、后续效力、其他程序和整条的履行另核。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.ReferralSteps
open LocalLaw.Conditional (Fact)

/- 《沈阳市地铁建设与运营管理条例》
https://flk.npc.gov.cn/detail?id=4028855b61cc679a0161cc7b41dc007b
原文节选
第九条（节选）　地铁线网规划、用地控制规划由市规划和国土主管部门会同市建设、交通等主管部门组织编制，报市人民政府批准。
报请批准或通过与结果记录
-/
def check_7cf88e5d32b3_9 : Rule :=
  ⟨"地铁线网规划、用地控制规划由市规划和国土主管部门会同市建设、交通等主管部门组织编制，", "报", "市人民政府", "批准", .approval⟩
theorem rule_7cf88e5d32b3_9 (e : Evidence) :
    review check_7cf88e5d32b3_9 e = .confirmed ↔ e.scope check_7cf88e5d32b3_9.context = .yes ∧ e.sameMatter = .yes ∧
      e.sent check_7cf88e5d32b3_9.send = .yes ∧ e.recipient check_7cf88e5d32b3_9.office = .yes ∧
      e.purpose check_7cf88e5d32b3_9.act = .yes ∧ outcome check_7cf88e5d32b3_9 e = .yes :=
  confirmed_iff check_7cf88e5d32b3_9 e
example : tests check_7cf88e5d32b3_9 =
    [.confirmed, .outside, .pending, .unrelated, .pending, .notSent, .pending,
     .wrongRecipient, .pending, .wrongPurpose, .pending, .confirmed, .confirmed, .noOutcome, .confirmed, .confirmed, .sentOnly] := by rfl

end LocalLaw.Supplement
