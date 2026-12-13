import LocalLaw.ReferralSteps

/- 节选句中一个报送或提请环节。外部先确认主体、事项、权限、适用条件和例外。
按原词核对报送动作、接收机关和所请事项。备案只另核收件，审议审批等核办理事实，
批准通过等核肯定结果，决定和表决只核有无相应动作。仅知报出时保留后续结果未知。
期限、后续效力、其他程序和整条的履行另核。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.ReferralSteps
open LocalLaw.Conditional (Fact)

/- 《宜宾市城镇绿化条例》
https://flk.npc.gov.cn/detail?id=ff8081818c24df58018ca557bf22558e
原文节选
第三十六条（节选）　市、县级人民政府城镇绿化建设管理主管部门会同自然资源主管部门，在征求有关方面意见后，拟定重点绿地名录报本级人民政府批准，并向社会公布。
报请批准或通过与结果记录
-/
def check_861b96fa9ff0_36 : Rule :=
  ⟨"市、县级人民政府城镇绿化建设管理主管部门会同自然资源主管部门，在征求有关方面意见后，拟定重点绿地名录", "报", "本级人民政府", "批准", .approval⟩
theorem rule_861b96fa9ff0_36 (e : Evidence) :
    review check_861b96fa9ff0_36 e = .confirmed ↔ e.scope check_861b96fa9ff0_36.context = .yes ∧ e.sameMatter = .yes ∧
      e.sent check_861b96fa9ff0_36.send = .yes ∧ e.recipient check_861b96fa9ff0_36.office = .yes ∧
      e.purpose check_861b96fa9ff0_36.act = .yes ∧ outcome check_861b96fa9ff0_36 e = .yes :=
  confirmed_iff check_861b96fa9ff0_36 e
example : tests check_861b96fa9ff0_36 =
    [.confirmed, .outside, .pending, .unrelated, .pending, .notSent, .pending,
     .wrongRecipient, .pending, .wrongPurpose, .pending, .confirmed, .confirmed, .noOutcome, .confirmed, .confirmed, .sentOnly] := by rfl

/- 《宜宾市城镇绿化条例》
https://flk.npc.gov.cn/detail?id=ff8081818c24df58018ca557bf22558e
原文节选
第三十九条（节选）　重点绿地的规划设计和更新改造方案应当按照重要程度和不同规模，由市、县级人民政府自然资源主管部门组织专家评审和部门会审，并按照规定程序报本级人民政府批准。
报请批准或通过与结果记录
-/
def check_861b96fa9ff0_39 : Rule :=
  ⟨"重点绿地的规划设计和更新改造方案应当按照重要程度和不同规模，由市、县级人民政府自然资源主管部门组织专家评审和部门会审，并按照规定程序", "报", "本级人民政府", "批准", .approval⟩
theorem rule_861b96fa9ff0_39 (e : Evidence) :
    review check_861b96fa9ff0_39 e = .confirmed ↔ e.scope check_861b96fa9ff0_39.context = .yes ∧ e.sameMatter = .yes ∧
      e.sent check_861b96fa9ff0_39.send = .yes ∧ e.recipient check_861b96fa9ff0_39.office = .yes ∧
      e.purpose check_861b96fa9ff0_39.act = .yes ∧ outcome check_861b96fa9ff0_39 e = .yes :=
  confirmed_iff check_861b96fa9ff0_39 e
example : tests check_861b96fa9ff0_39 =
    [.confirmed, .outside, .pending, .unrelated, .pending, .notSent, .pending,
     .wrongRecipient, .pending, .wrongPurpose, .pending, .confirmed, .confirmed, .noOutcome, .confirmed, .confirmed, .sentOnly] := by rfl

end LocalLaw.Supplement
