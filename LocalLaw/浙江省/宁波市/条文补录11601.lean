import LocalLaw.ReferralSteps

/- 节选句中一个报送或提请环节。外部先确认主体、事项、权限、适用条件和例外。
按原词核对报送动作、接收机关和所请事项。备案只另核收件，审议审批等核办理事实，
批准通过等核肯定结果，决定和表决只核有无相应动作。仅知报出时保留后续结果未知。
期限、后续效力、其他程序和整条的履行另核。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.ReferralSteps
open LocalLaw.Conditional (Fact)

/- 《宁波市中等职业教育条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161286bf8e32a6c
原文节选
第三十三条（节选）　学费和杂费的收取标准由市、县（市）教育、劳动、物价部门在省规定的项目和收费幅度范围内提出实施方案，报同级人民政府批准。
报请批准或通过与结果记录
-/
def check_a89cd1c9031c_33 : Rule :=
  ⟨"学费和杂费的收取标准由市、县（市）教育、劳动、物价部门在省规定的项目和收费幅度范围内提出实施方案，", "报", "同级人民政府", "批准", .approval⟩
theorem rule_a89cd1c9031c_33 (e : Evidence) :
    review check_a89cd1c9031c_33 e = .confirmed ↔ e.scope check_a89cd1c9031c_33.context = .yes ∧ e.sameMatter = .yes ∧
      e.sent check_a89cd1c9031c_33.send = .yes ∧ e.recipient check_a89cd1c9031c_33.office = .yes ∧
      e.purpose check_a89cd1c9031c_33.act = .yes ∧ outcome check_a89cd1c9031c_33 e = .yes :=
  confirmed_iff check_a89cd1c9031c_33 e
example : tests check_a89cd1c9031c_33 =
    [.confirmed, .outside, .pending, .unrelated, .pending, .notSent, .pending,
     .wrongRecipient, .pending, .wrongPurpose, .pending, .confirmed, .confirmed, .noOutcome, .confirmed, .confirmed, .sentOnly] := by rfl

end LocalLaw.Supplement
