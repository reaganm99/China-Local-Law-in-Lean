import LocalLaw.ReferralSteps

/- 节选句中一个报送或提请环节。外部先确认主体、事项、权限、适用条件和例外。
按原词核对报送动作、接收机关和所请事项。备案只另核收件，审议审批等核办理事实，
批准通过等核肯定结果，决定和表决只核有无相应动作。仅知报出时保留后续结果未知。
期限、后续效力、其他程序和整条的履行另核。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.ReferralSteps
open LocalLaw.Conditional (Fact)

/- 《山东省企业国有资产监督管理条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127cd0f5a0d4c
原文节选
第二十六条（节选）　国有资本经营预算按年度单独编制，纳入本级人民政府预算，报本级人民代表大会审查批准。
报请批准或通过与结果记录
-/
def check_d4ffc7ba2a70_26 : Rule :=
  ⟨"国有资本经营预算按年度单独编制，纳入本级人民政府预算，", "报", "本级人民代表大会", "审查批准", .approval⟩
theorem rule_d4ffc7ba2a70_26 (e : Evidence) :
    review check_d4ffc7ba2a70_26 e = .confirmed ↔ e.scope check_d4ffc7ba2a70_26.context = .yes ∧ e.sameMatter = .yes ∧
      e.sent check_d4ffc7ba2a70_26.send = .yes ∧ e.recipient check_d4ffc7ba2a70_26.office = .yes ∧
      e.purpose check_d4ffc7ba2a70_26.act = .yes ∧ outcome check_d4ffc7ba2a70_26 e = .yes :=
  confirmed_iff check_d4ffc7ba2a70_26 e
example : tests check_d4ffc7ba2a70_26 =
    [.confirmed, .outside, .pending, .unrelated, .pending, .notSent, .pending,
     .wrongRecipient, .pending, .wrongPurpose, .pending, .confirmed, .confirmed, .noOutcome, .confirmed, .confirmed, .sentOnly] := by rfl

/- 《山东省港口条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161283ca0b67c15
原文节选
第九条（节选）　主要港口的总体规划依法报经批准并公布实施；重要港口的总体规划由省人民政府征求国务院交通运输主管部门意见后批准并公布实施，重要港口名录由省人民政府征求国务院交通运输主管部门意见后确定并公布；其他港口的总体规划由设区的市人民政府批准后公布实施，并报省人民政府备案。
备案报送与收件事实
-/
def check_4d5da570eeed_9 : Rule :=
  ⟨"主要港口的总体规划依法报经批准并公布实施；重要港口的总体规划由省人民政府征求国务院交通运输主管部门意见后批准并公布实施，重要港口名录由省人民政府征求国务院交通运输主管部门意见后确定并公布；其他港口的总体规划由设区的市人民政府批准后公布实施，并", "报", "省人民政府", "备案", .filing⟩
theorem rule_4d5da570eeed_9 (e : Evidence) :
    review check_4d5da570eeed_9 e = .confirmed ↔ e.scope check_4d5da570eeed_9.context = .yes ∧ e.sameMatter = .yes ∧
      e.sent check_4d5da570eeed_9.send = .yes ∧ e.recipient check_4d5da570eeed_9.office = .yes ∧
      e.purpose check_4d5da570eeed_9.act = .yes ∧ outcome check_4d5da570eeed_9 e = .yes :=
  confirmed_iff check_4d5da570eeed_9 e
example : tests check_4d5da570eeed_9 =
    [.confirmed, .outside, .pending, .unrelated, .pending, .notSent, .pending,
     .wrongRecipient, .pending, .wrongPurpose, .pending, .noOutcome, .confirmed, .confirmed, .confirmed, .confirmed, .sentOnly] := by rfl

end LocalLaw.Supplement
