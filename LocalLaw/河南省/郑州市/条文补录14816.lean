import LocalLaw.ReferralSteps

/- 节选句中一个报送或提请环节。外部先确认主体、事项、权限、适用条件和例外。
按原词核对报送动作、接收机关和所请事项。备案只另核收件，审议审批等核办理事实，
批准通过等核肯定结果，决定和表决只核有无相应动作。仅知报出时保留后续结果未知。
期限、后续效力、其他程序和整条的履行另核。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.ReferralSteps
open LocalLaw.Conditional (Fact)

/- 《郑州市政府投资项目管理条例》
https://flk.npc.gov.cn/detail?id=2c90e5ba688825240168ad53fe490abc
原文节选
第二十四条（节选）　因政策调整或者设备、原材料价格上涨等不可预见的因素引起项目总投资增加的，建设单位应当编制项目调整概算，经市投资主管部门审核后报市人民政府批准。
报请批准或通过与结果记录
-/
def check_e6eb2030c465_24 : Rule :=
  ⟨"因政策调整或者设备、原材料价格上涨等不可预见的因素引起项目总投资增加的，建设单位应当编制项目调整概算，经市投资主管部门审核后", "报", "市人民政府", "批准", .approval⟩
theorem rule_e6eb2030c465_24 (e : Evidence) :
    review check_e6eb2030c465_24 e = .confirmed ↔ e.scope check_e6eb2030c465_24.context = .yes ∧ e.sameMatter = .yes ∧
      e.sent check_e6eb2030c465_24.send = .yes ∧ e.recipient check_e6eb2030c465_24.office = .yes ∧
      e.purpose check_e6eb2030c465_24.act = .yes ∧ outcome check_e6eb2030c465_24 e = .yes :=
  confirmed_iff check_e6eb2030c465_24 e
example : tests check_e6eb2030c465_24 =
    [.confirmed, .outside, .pending, .unrelated, .pending, .notSent, .pending,
     .wrongRecipient, .pending, .wrongPurpose, .pending, .confirmed, .confirmed, .noOutcome, .confirmed, .confirmed, .sentOnly] := by rfl

end LocalLaw.Supplement
