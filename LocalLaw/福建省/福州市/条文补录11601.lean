import LocalLaw.ReferralSteps

/- 节选句中一个报送或提请环节。外部先确认主体、事项、权限、适用条件和例外。
按原词核对报送动作、接收机关和所请事项。备案只另核收件，审议审批等核办理事实，
批准通过等核肯定结果，决定和表决只核有无相应动作。仅知报出时保留后续结果未知。
期限、后续效力、其他程序和整条的履行另核。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.ReferralSteps
open LocalLaw.Conditional (Fact)

/- 《福州保税区条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161285e3f131d75
原文节选
第九条（节选）　企业的建设工程设计方案须符合保税区总体规划，并报管委会备案。
备案报送与收件事实
-/
def check_de36b2fe3259_9 : Rule :=
  ⟨"企业的建设工程设计方案须符合保税区总体规划，并", "报", "管委会", "备案", .filing⟩
theorem rule_de36b2fe3259_9 (e : Evidence) :
    review check_de36b2fe3259_9 e = .confirmed ↔ e.scope check_de36b2fe3259_9.context = .yes ∧ e.sameMatter = .yes ∧
      e.sent check_de36b2fe3259_9.send = .yes ∧ e.recipient check_de36b2fe3259_9.office = .yes ∧
      e.purpose check_de36b2fe3259_9.act = .yes ∧ outcome check_de36b2fe3259_9 e = .yes :=
  confirmed_iff check_de36b2fe3259_9 e
example : tests check_de36b2fe3259_9 =
    [.confirmed, .outside, .pending, .unrelated, .pending, .notSent, .pending,
     .wrongRecipient, .pending, .wrongPurpose, .pending, .noOutcome, .confirmed, .confirmed, .confirmed, .confirmed, .sentOnly] := by rfl

/- 《福州市人民代表大会及其常务委员会立法条例》
https://flk.npc.gov.cn/detail?id=ff808181927f0e7b019666ba2eb74c11
原文节选
第六十四条（节选）　法制委员会根据常务委员会组成人员的审议意见，提出对备案规章撤销案审议的报告，经主任会议研究，提请常务委员会会议审议决定。
提请决定与决定记录
-/
def check_9a18f0e06cd7_64 : Rule :=
  ⟨"法制委员会根据常务委员会组成人员的审议意见，提出对备案规章撤销案审议的报告，经主任会议研究，", "提请", "常务委员会会议", "审议决定", .decision⟩
theorem rule_9a18f0e06cd7_64 (e : Evidence) :
    review check_9a18f0e06cd7_64 e = .confirmed ↔ e.scope check_9a18f0e06cd7_64.context = .yes ∧ e.sameMatter = .yes ∧
      e.sent check_9a18f0e06cd7_64.send = .yes ∧ e.recipient check_9a18f0e06cd7_64.office = .yes ∧
      e.purpose check_9a18f0e06cd7_64.act = .yes ∧ outcome check_9a18f0e06cd7_64 e = .yes :=
  confirmed_iff check_9a18f0e06cd7_64 e
example : tests check_9a18f0e06cd7_64 =
    [.confirmed, .outside, .pending, .unrelated, .pending, .notSent, .pending,
     .wrongRecipient, .pending, .wrongPurpose, .pending, .confirmed, .confirmed, .confirmed, .noOutcome, .confirmed, .sentOnly] := by rfl

/- 《福州市地下热水(温泉)管理办法》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127ecef872ca7
原文节选
第十九条（节选）　勘查单位钻成的勘探井转为开采取用温泉的，应报请市温泉主管部门审查批准。
报请批准或通过与结果记录
-/
def check_dd06532b5e90_19 : Rule :=
  ⟨"勘查单位钻成的勘探井转为开采取用温泉的，应", "报请", "市温泉主管部门", "审查批准", .approval⟩
theorem rule_dd06532b5e90_19 (e : Evidence) :
    review check_dd06532b5e90_19 e = .confirmed ↔ e.scope check_dd06532b5e90_19.context = .yes ∧ e.sameMatter = .yes ∧
      e.sent check_dd06532b5e90_19.send = .yes ∧ e.recipient check_dd06532b5e90_19.office = .yes ∧
      e.purpose check_dd06532b5e90_19.act = .yes ∧ outcome check_dd06532b5e90_19 e = .yes :=
  confirmed_iff check_dd06532b5e90_19 e
example : tests check_dd06532b5e90_19 =
    [.confirmed, .outside, .pending, .unrelated, .pending, .notSent, .pending,
     .wrongRecipient, .pending, .wrongPurpose, .pending, .confirmed, .confirmed, .noOutcome, .confirmed, .confirmed, .sentOnly] := by rfl

end LocalLaw.Supplement
