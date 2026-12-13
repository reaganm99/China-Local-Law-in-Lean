import LocalLaw.ConditionalRoutes

/- 仅判断完整条件成立时是否进入相应后件。前件内的否定、并列、择一、期限和交叉引用须整体核实。
适用主体、例外及后件的程序前提均另核。后件全文作为本分支的定位依据，仍须逐项核对其中的要求。
未触发不能反推出相反的实体结论。本模型不判断其他依据的效力。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.ConditionalRoutes

/- 《昌吉回族自治州人民代表大会及其常务委员会立法条例》
https://flk.npc.gov.cn/detail?id=ff808181927f0e7b0196d24b6256773c
原文节选
第五十九条（节选）　自治州人民代表大会及其常务委员会全体会议表决通过的地方性法规、自治条例和单行条例，在自治区人民代表大会常务委员会批准前，因出现重大问题需要进一步研究的，由常务委员会主任会议提请常务委员会会议审议决定是否向自治区人民代表大会常务委员会申请撤回。
按条内指引核对完整前件与指定办理分支
-/
def check_5618bb46c001_59 : Rule :=
  ⟨"自治州人民代表大会及其常务委员会全体会议表决通过的地方性法规、自治条例和单行条例，在自治区人民代表大会常务委员会批准前，因出现重大问题需要进一步研究的", "由常务委员会主任会议提请常务委员会会议审议决定是否向自治区人民代表大会常务委员会申请撤回", .assignment⟩
theorem rule_5618bb46c001_59 (e : Evidence) :
    applyRule check_5618bb46c001_59 e = result check_5618bb46c001_59.mode ↔
      e.sameMatter = true ∧ e.applicable = .yes ∧ e.conditionFacts check_5618bb46c001_59.condition = .yes ∧
      e.exceptionApplies = .no ∧ e.responseScope check_5618bb46c001_59.response = .yes :=
  triggered_iff check_5618bb46c001_59 e
example : tests check_5618bb46c001_59 =
    [.assigned, .outside, .outside, .pending, .notTriggered, .pending,
     .exception, .pending, .outside, .pending, .notTriggered] := by rfl

/- 《昌吉回族自治州居民燃气安全管理条例》
https://flk.npc.gov.cn/detail?id=ff808181994cc0f401994ce8da1200b4
原文节选
第十九条（节选）　任何单位和个人发现燃气安全隐患应当及时向燃气管理部门报告，经查实并有效避免事故发生的，由当地人民政府或者燃气管理部门予以表彰、奖励。
按条内指引核对完整前件与指定办理分支
-/
def check_2604c7f7ecb3_19 : Rule :=
  ⟨"任何单位和个人发现燃气安全隐患应当及时向燃气管理部门报告，经查实并有效避免事故发生的", "由当地人民政府或者燃气管理部门予以表彰、奖励", .assignment⟩
theorem rule_2604c7f7ecb3_19 (e : Evidence) :
    applyRule check_2604c7f7ecb3_19 e = result check_2604c7f7ecb3_19.mode ↔
      e.sameMatter = true ∧ e.applicable = .yes ∧ e.conditionFacts check_2604c7f7ecb3_19.condition = .yes ∧
      e.exceptionApplies = .no ∧ e.responseScope check_2604c7f7ecb3_19.response = .yes :=
  triggered_iff check_2604c7f7ecb3_19 e
example : tests check_2604c7f7ecb3_19 =
    [.assigned, .outside, .outside, .pending, .notTriggered, .pending,
     .exception, .pending, .outside, .pending, .notTriggered] := by rfl

/- 《江布拉克景区保护管理条例》
https://flk.npc.gov.cn/detail?id=2c90e5bb65c68cfd01678d25a7fa1c95
原文节选
第二十五条（节选）　违反本条例规定，造成国家、集体或者个人财产损失的，不因当事人受到行政处罚或者处分而免除其应当依法承担的赔偿责任。
按条内指引核对完整前件与应办分支
-/
def check_aa508585ef3c_25 : Rule :=
  ⟨"违反本条例规定，造成国家、集体或者个人财产损失的", "不因当事人受到行政处罚或者处分而免除其应当依法承担的赔偿责任", .duty⟩
theorem rule_aa508585ef3c_25 (e : Evidence) :
    applyRule check_aa508585ef3c_25 e = result check_aa508585ef3c_25.mode ↔
      e.sameMatter = true ∧ e.applicable = .yes ∧ e.conditionFacts check_aa508585ef3c_25.condition = .yes ∧
      e.exceptionApplies = .no ∧ e.responseScope check_aa508585ef3c_25.response = .yes :=
  triggered_iff check_aa508585ef3c_25 e
example : tests check_aa508585ef3c_25 =
    [.required, .outside, .outside, .pending, .notTriggered, .pending,
     .exception, .pending, .outside, .pending, .notTriggered] := by rfl

end LocalLaw.Supplement
