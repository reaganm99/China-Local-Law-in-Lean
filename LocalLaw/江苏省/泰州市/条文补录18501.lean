import LocalLaw.ConditionalRoutes

/- 仅判断完整条件成立时是否进入相应后件。前件内的否定、并列、择一、期限和交叉引用须整体核实。
适用主体、例外及后件的程序前提均另核。后件全文作为本分支的定位依据，仍须逐项核对其中的要求。
未触发不能反推出相反的实体结论。本模型不判断其他依据的效力。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.ConditionalRoutes

/- 《泰州市历史文化名城名镇保护条例》
https://flk.npc.gov.cn/detail?id=2c90e5bb65c68cfd0167e01672444421
原文节选
第五十二条（节选）　本条例规定的行政处罚，按照城市管理相对集中行政处罚权的相关规定，应当由城市管理部门行使的，从其规定。
按条内指引核对完整前件与适用依据分支
-/
def check_906544868dc1_52 : Rule :=
  ⟨"本条例规定的行政处罚，按照城市管理相对集中行政处罚权的相关规定，应当由城市管理部门行使的", "从其规定", .referral⟩
theorem rule_906544868dc1_52 (e : Evidence) :
    applyRule check_906544868dc1_52 e = result check_906544868dc1_52.mode ↔
      e.sameMatter = true ∧ e.applicable = .yes ∧ e.conditionFacts check_906544868dc1_52.condition = .yes ∧
      e.exceptionApplies = .no ∧ e.responseScope check_906544868dc1_52.response = .yes :=
  triggered_iff check_906544868dc1_52 e
example : tests check_906544868dc1_52 =
    [.referred, .outside, .outside, .pending, .notTriggered, .pending,
     .exception, .pending, .outside, .pending, .notTriggered] := by rfl

/- 《泰州市河长制工作条例》
https://flk.npc.gov.cn/detail?id=ff8081817cbadfae017cc62c90fa3c26
原文节选
第三十二条（节选）　各级河长制工作机构、河长制工作责任单位有下列行为之一的，由本级河长对该单位负责人进行提醒、约谈或者提请本级人民政府约谈该单位负责人；
按条内指引核对完整前件与指定办理分支
-/
def check_4aee7ae41467_32 : Rule :=
  ⟨"各级河长制工作机构、河长制工作责任单位有下列行为之一的", "由本级河长对该单位负责人进行提醒、约谈或者提请本级人民政府约谈该单位负责人", .assignment⟩
theorem rule_4aee7ae41467_32 (e : Evidence) :
    applyRule check_4aee7ae41467_32 e = result check_4aee7ae41467_32.mode ↔
      e.sameMatter = true ∧ e.applicable = .yes ∧ e.conditionFacts check_4aee7ae41467_32.condition = .yes ∧
      e.exceptionApplies = .no ∧ e.responseScope check_4aee7ae41467_32.response = .yes :=
  triggered_iff check_4aee7ae41467_32 e
example : tests check_4aee7ae41467_32 =
    [.assigned, .outside, .outside, .pending, .notTriggered, .pending,
     .exception, .pending, .outside, .pending, .notTriggered] := by rfl

/- 《泰州市绿化条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff541ea01a084fe1dbf36dc
原文节选
第四十一条（节选）　本条例规定的行政处罚，按照相对集中行政处罚权的相关规定应当由其他执法主体行使的，依照其规定执行。
按条内指引核对完整前件与适用依据分支
-/
def check_737f61e9ffd7_41 : Rule :=
  ⟨"本条例规定的行政处罚，按照相对集中行政处罚权的相关规定应当由其他执法主体行使的", "依照其规定执行", .referral⟩
theorem rule_737f61e9ffd7_41 (e : Evidence) :
    applyRule check_737f61e9ffd7_41 e = result check_737f61e9ffd7_41.mode ↔
      e.sameMatter = true ∧ e.applicable = .yes ∧ e.conditionFacts check_737f61e9ffd7_41.condition = .yes ∧
      e.exceptionApplies = .no ∧ e.responseScope check_737f61e9ffd7_41.response = .yes :=
  triggered_iff check_737f61e9ffd7_41 e
example : tests check_737f61e9ffd7_41 =
    [.referred, .outside, .outside, .pending, .notTriggered, .pending,
     .exception, .pending, .outside, .pending, .notTriggered] := by rfl

end LocalLaw.Supplement
