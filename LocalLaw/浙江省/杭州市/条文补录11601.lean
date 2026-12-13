import LocalLaw.ReferralSteps

/- 节选句中一个报送或提请环节。外部先确认主体、事项、权限、适用条件和例外。
按原词核对报送动作、接收机关和所请事项。备案只另核收件，审议审批等核办理事实，
批准通过等核肯定结果，决定和表决只核有无相应动作。仅知报出时保留后续结果未知。
期限、后续效力、其他程序和整条的履行另核。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.ReferralSteps
open LocalLaw.Conditional (Fact)

/- 《杭州市地名管理办法》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127f8412438d5
原文节选
第十九条（节选）　因自然变化消失的地名，由区、县（市）地名主管部门报市地名主管部门注销；因行政区划调整、城市建设而消失的地名，由有关主管部门或者建设单位报区、县（市）地名主管部门注销，并报市地名主管部门备案。
备案报送与收件事实
-/
def check_de0b118bafec_19 : Rule :=
  ⟨"因自然变化消失的地名，由区、县（市）地名主管部门报市地名主管部门注销；因行政区划调整、城市建设而消失的地名，由有关主管部门或者建设单位报区、县（市）地名主管部门注销，并", "报", "市地名主管部门", "备案", .filing⟩
theorem rule_de0b118bafec_19 (e : Evidence) :
    review check_de0b118bafec_19 e = .confirmed ↔ e.scope check_de0b118bafec_19.context = .yes ∧ e.sameMatter = .yes ∧
      e.sent check_de0b118bafec_19.send = .yes ∧ e.recipient check_de0b118bafec_19.office = .yes ∧
      e.purpose check_de0b118bafec_19.act = .yes ∧ outcome check_de0b118bafec_19 e = .yes :=
  confirmed_iff check_de0b118bafec_19 e
example : tests check_de0b118bafec_19 =
    [.confirmed, .outside, .pending, .unrelated, .pending, .notSent, .pending,
     .wrongRecipient, .pending, .wrongPurpose, .pending, .noOutcome, .confirmed, .confirmed, .confirmed, .confirmed, .sentOnly] := by rfl

end LocalLaw.Supplement
