import LocalLaw.ConditionalRoutes

/- 仅判断完整条件成立时是否进入相应后件。前件内的否定、并列、择一、期限和交叉引用须整体核实。
适用主体、例外及后件的程序前提均另核。后件全文作为本分支的定位依据，仍须逐项核对其中的要求。
未触发不能反推出相反的实体结论。本模型不判断其他依据的效力。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.ConditionalRoutes

/- 《云南省产品质量监督管理条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161283a7fe979f9
原文节选
第十六条（节选）　不出示监督检查通知和有关检查凭证的，被检方有权拒绝其检查。
完整前件与行权分支
-/
def check_a038fca6cae9_16 : Rule :=
  ⟨"不出示监督检查通知和有关检查凭证的", "被检方有权拒绝其检查", .right⟩
theorem rule_a038fca6cae9_16 (e : Evidence) :
    applyRule check_a038fca6cae9_16 e = result check_a038fca6cae9_16.mode ↔
      e.sameMatter = true ∧ e.applicable = .yes ∧ e.conditionFacts check_a038fca6cae9_16.condition = .yes ∧
      e.exceptionApplies = .no ∧ e.responseScope check_a038fca6cae9_16.response = .yes :=
  triggered_iff check_a038fca6cae9_16 e
example : tests check_a038fca6cae9_16 =
    [.available, .outside, .outside, .pending, .notTriggered, .pending,
     .exception, .pending, .outside, .pending, .notTriggered] := by rfl

/- 《云南省消费者权益保护条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127d4efff13f5
原文节选
第六条（节选）　无正当理由拒不答复的，可以通报或者通过大众传播媒介予以披露。
完整前件与可选分支
-/
def check_213c6e873c81_6 : Rule :=
  ⟨"无正当理由拒不答复的", "可以通报或者通过大众传播媒介予以披露", .option⟩
theorem rule_213c6e873c81_6 (e : Evidence) :
    applyRule check_213c6e873c81_6 e = result check_213c6e873c81_6.mode ↔
      e.sameMatter = true ∧ e.applicable = .yes ∧ e.conditionFacts check_213c6e873c81_6.condition = .yes ∧
      e.exceptionApplies = .no ∧ e.responseScope check_213c6e873c81_6.response = .yes :=
  triggered_iff check_213c6e873c81_6 e
example : tests check_213c6e873c81_6 =
    [.possible, .outside, .outside, .pending, .notTriggered, .pending,
     .exception, .pending, .outside, .pending, .notTriggered] := by rfl

/- 《云南省职业技能鉴定管理条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127e40a542314
原文节选
第十一条（节选）　国家题库中没有的，由省劳动保障行政部门的职业技能鉴定中心组织专家拟订。
完整前件与指定办理分支
-/
def check_e4a7f96d9fec_11 : Rule :=
  ⟨"国家题库中没有的", "由省劳动保障行政部门的职业技能鉴定中心组织专家拟订", .assignment⟩
theorem rule_e4a7f96d9fec_11 (e : Evidence) :
    applyRule check_e4a7f96d9fec_11 e = result check_e4a7f96d9fec_11.mode ↔
      e.sameMatter = true ∧ e.applicable = .yes ∧ e.conditionFacts check_e4a7f96d9fec_11.condition = .yes ∧
      e.exceptionApplies = .no ∧ e.responseScope check_e4a7f96d9fec_11.response = .yes :=
  triggered_iff check_e4a7f96d9fec_11 e
example : tests check_e4a7f96d9fec_11 =
    [.assigned, .outside, .outside, .pending, .notTriggered, .pending,
     .exception, .pending, .outside, .pending, .notTriggered] := by rfl

end LocalLaw.Supplement
