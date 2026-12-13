import LocalLaw.ReferralSteps

/- 节选句中一个报送或提请环节。外部先确认主体、事项、权限、适用条件和例外。
按原词核对报送动作、接收机关和所请事项。备案只另核收件，审议审批等核办理事实，
批准通过等核肯定结果，决定和表决只核有无相应动作。仅知报出时保留后续结果未知。
期限、后续效力、其他程序和整条的履行另核。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.ReferralSteps
open LocalLaw.Conditional (Fact)

/- 《云南省人民代表大会及其常务委员会立法条例》
https://flk.npc.gov.cn/detail?id=ff8081818d736e08018dd37223b7249b
原文节选
第五十六条（节选）　自治州、自治县的人民代表大会有权依照当地民族的政治、经济和文化的特点，制定自治条例和单行条例，报常务委员会批准后生效。
报请批准或通过与结果记录
-/
def check_97c3cc85b930_56 : Rule :=
  ⟨"自治州、自治县的人民代表大会有权依照当地民族的政治、经济和文化的特点，制定自治条例和单行条例，", "报", "常务委员会", "批准", .approval⟩
theorem rule_97c3cc85b930_56 (e : Evidence) :
    review check_97c3cc85b930_56 e = .confirmed ↔ e.scope check_97c3cc85b930_56.context = .yes ∧ e.sameMatter = .yes ∧
      e.sent check_97c3cc85b930_56.send = .yes ∧ e.recipient check_97c3cc85b930_56.office = .yes ∧
      e.purpose check_97c3cc85b930_56.act = .yes ∧ outcome check_97c3cc85b930_56 e = .yes :=
  confirmed_iff check_97c3cc85b930_56 e
example : tests check_97c3cc85b930_56 =
    [.confirmed, .outside, .pending, .unrelated, .pending, .notSent, .pending,
     .wrongRecipient, .pending, .wrongPurpose, .pending, .confirmed, .confirmed, .noOutcome, .confirmed, .confirmed, .sentOnly] := by rfl

/- 《云南省人民代表大会议事规则》
https://flk.npc.gov.cn/detail?id=ff808181889571e00188b8ea97290be1
原文节选
第四十八条（节选）　大会秘书处受主席团委托，起草关于上一年度全省国民经济和社会发展计划执行情况与本年度计划的决议草案、关于上一年度全省预算执行情况与本年度预算的决议草案，经主席团会议通过后，交各代表团审议，并提请大会全体会议表决。
交付表决与表决记录
-/
def check_b8a7c30951b7_48 : Rule :=
  ⟨"大会秘书处受主席团委托，起草关于上一年度全省国民经济和社会发展计划执行情况与本年度计划的决议草案、关于上一年度全省预算执行情况与本年度预算的决议草案，经主席团会议通过后，交各代表团审议，并", "提请", "大会全体会议", "表决", .vote⟩
theorem rule_b8a7c30951b7_48 (e : Evidence) :
    review check_b8a7c30951b7_48 e = .confirmed ↔ e.scope check_b8a7c30951b7_48.context = .yes ∧ e.sameMatter = .yes ∧
      e.sent check_b8a7c30951b7_48.send = .yes ∧ e.recipient check_b8a7c30951b7_48.office = .yes ∧
      e.purpose check_b8a7c30951b7_48.act = .yes ∧ outcome check_b8a7c30951b7_48 e = .yes :=
  confirmed_iff check_b8a7c30951b7_48 e
example : tests check_b8a7c30951b7_48 =
    [.confirmed, .outside, .pending, .unrelated, .pending, .notSent, .pending,
     .wrongRecipient, .pending, .wrongPurpose, .pending, .confirmed, .confirmed, .confirmed, .confirmed, .noOutcome, .sentOnly] := by rfl

/- 《云南省人民代表大会议事规则》
https://flk.npc.gov.cn/detail?id=ff808181889571e00188b8ea97290be1
原文节选
第五十九条（节选）　省人民代表大会常务委员会决定接受辞职的，报省人民代表大会下次会议备案。
备案报送与收件事实
-/
def check_b8a7c30951b7_59 : Rule :=
  ⟨"省人民代表大会常务委员会决定接受辞职的，", "报", "省人民代表大会下次会议", "备案", .filing⟩
theorem rule_b8a7c30951b7_59 (e : Evidence) :
    review check_b8a7c30951b7_59 e = .confirmed ↔ e.scope check_b8a7c30951b7_59.context = .yes ∧ e.sameMatter = .yes ∧
      e.sent check_b8a7c30951b7_59.send = .yes ∧ e.recipient check_b8a7c30951b7_59.office = .yes ∧
      e.purpose check_b8a7c30951b7_59.act = .yes ∧ outcome check_b8a7c30951b7_59 e = .yes :=
  confirmed_iff check_b8a7c30951b7_59 e
example : tests check_b8a7c30951b7_59 =
    [.confirmed, .outside, .pending, .unrelated, .pending, .notSent, .pending,
     .wrongRecipient, .pending, .wrongPurpose, .pending, .noOutcome, .confirmed, .confirmed, .confirmed, .confirmed, .sentOnly] := by rfl

/- 《云南省机构编制管理条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127dccdfe1b95
原文节选
第三十五条（节选）　州（市）、县（市、区）国家机关所属部门相当于处级或者科级事业单位的设置和调整，经同级有关国家机关同意后，报上一级机构编制管理机关审批。
送交审议或审核与办理记录
-/
def check_9e3bf129cc3b_35 : Rule :=
  ⟨"州（市）、县（市、区）国家机关所属部门相当于处级或者科级事业单位的设置和调整，经同级有关国家机关同意后，", "报", "上一级机构编制管理机关", "审批", .review⟩
theorem rule_9e3bf129cc3b_35 (e : Evidence) :
    review check_9e3bf129cc3b_35 e = .confirmed ↔ e.scope check_9e3bf129cc3b_35.context = .yes ∧ e.sameMatter = .yes ∧
      e.sent check_9e3bf129cc3b_35.send = .yes ∧ e.recipient check_9e3bf129cc3b_35.office = .yes ∧
      e.purpose check_9e3bf129cc3b_35.act = .yes ∧ outcome check_9e3bf129cc3b_35 e = .yes :=
  confirmed_iff check_9e3bf129cc3b_35 e
example : tests check_9e3bf129cc3b_35 =
    [.confirmed, .outside, .pending, .unrelated, .pending, .notSent, .pending,
     .wrongRecipient, .pending, .wrongPurpose, .pending, .confirmed, .noOutcome, .confirmed, .confirmed, .confirmed, .sentOnly] := by rfl

/- 《云南省非税收入管理条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127ea18872988
原文节选
第二十二条（节选）　涉及省与州（市）、县（市、区）政府间的非税收入分享比例，由省人民政府财政部门征求相关州（市）、县（市、区）人民政府意见后，按照分级财政管理体制提出分享方案，报省人民政府批准后执行。
报请批准或通过与结果记录
-/
def check_177328e32259_22 : Rule :=
  ⟨"涉及省与州（市）、县（市、区）政府间的非税收入分享比例，由省人民政府财政部门征求相关州（市）、县（市、区）人民政府意见后，按照分级财政管理体制提出分享方案，", "报", "省人民政府", "批准", .approval⟩
theorem rule_177328e32259_22 (e : Evidence) :
    review check_177328e32259_22 e = .confirmed ↔ e.scope check_177328e32259_22.context = .yes ∧ e.sameMatter = .yes ∧
      e.sent check_177328e32259_22.send = .yes ∧ e.recipient check_177328e32259_22.office = .yes ∧
      e.purpose check_177328e32259_22.act = .yes ∧ outcome check_177328e32259_22 e = .yes :=
  confirmed_iff check_177328e32259_22 e
example : tests check_177328e32259_22 =
    [.confirmed, .outside, .pending, .unrelated, .pending, .notSent, .pending,
     .wrongRecipient, .pending, .wrongPurpose, .pending, .confirmed, .confirmed, .noOutcome, .confirmed, .confirmed, .sentOnly] := by rfl

/- 《云南省非税收入管理条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127ea18872988
原文节选
第二十七条（节选）　需要销毁的非税收入票据，由主管部门或者执收单位报本级人民政府财政部门核准后，按照规定销毁。
报请批准或通过与结果记录
-/
def check_177328e32259_27 : Rule :=
  ⟨"需要销毁的非税收入票据，由主管部门或者执收单位", "报", "本级人民政府财政部门", "核准", .approval⟩
theorem rule_177328e32259_27 (e : Evidence) :
    review check_177328e32259_27 e = .confirmed ↔ e.scope check_177328e32259_27.context = .yes ∧ e.sameMatter = .yes ∧
      e.sent check_177328e32259_27.send = .yes ∧ e.recipient check_177328e32259_27.office = .yes ∧
      e.purpose check_177328e32259_27.act = .yes ∧ outcome check_177328e32259_27 e = .yes :=
  confirmed_iff check_177328e32259_27 e
example : tests check_177328e32259_27 =
    [.confirmed, .outside, .pending, .unrelated, .pending, .notSent, .pending,
     .wrongRecipient, .pending, .wrongPurpose, .pending, .confirmed, .confirmed, .noOutcome, .confirmed, .confirmed, .sentOnly] := by rfl

end LocalLaw.Supplement
