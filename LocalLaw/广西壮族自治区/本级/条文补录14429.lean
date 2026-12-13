import LocalLaw.ReferralSteps

/- 节选句中一个报送或提请环节。外部先确认主体、事项、权限、适用条件和例外。
按原词核对报送动作、接收机关和所请事项。备案只另核收件，审议审批等核办理事实，
批准通过等核肯定结果，决定和表决只核有无相应动作。仅知报出时保留后续结果未知。
期限、后续效力、其他程序和整条的履行另核。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.ReferralSteps
open LocalLaw.Conditional (Fact)

/- 《海峡两岸（广西玉林）农业合作试验区条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127e25104213e
原文节选
第十八条（节选）　临时使用的土地报县级以上人民政府有关主管部门批准。
报请批准或通过与结果记录
-/
def check_f121466f2ac8_18 : Rule :=
  ⟨"临时使用的土地", "报", "县级以上人民政府有关主管部门", "批准", .approval⟩
theorem rule_f121466f2ac8_18 (e : Evidence) :
    review check_f121466f2ac8_18 e = .confirmed ↔ e.scope check_f121466f2ac8_18.context = .yes ∧ e.sameMatter = .yes ∧
      e.sent check_f121466f2ac8_18.send = .yes ∧ e.recipient check_f121466f2ac8_18.office = .yes ∧
      e.purpose check_f121466f2ac8_18.act = .yes ∧ outcome check_f121466f2ac8_18 e = .yes :=
  confirmed_iff check_f121466f2ac8_18 e
example : tests check_f121466f2ac8_18 =
    [.confirmed, .outside, .pending, .unrelated, .pending, .notSent, .pending,
     .wrongRecipient, .pending, .wrongPurpose, .pending, .confirmed, .confirmed, .noOutcome, .confirmed, .confirmed, .sentOnly] := by rfl

end LocalLaw.Supplement
