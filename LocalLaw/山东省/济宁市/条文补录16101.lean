import LocalLaw.ConditionalRoutes

/- 仅判断完整条件成立时是否进入相应后件。前件内的否定、并列、择一、期限和交叉引用须整体核实。
适用主体、例外及后件的程序前提均另核。后件全文作为本分支的定位依据，仍须逐项核对其中的要求。
未触发不能反推出相反的实体结论。本模型不判断其他依据的效力。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.ConditionalRoutes

/- 《济宁市养犬管理条例》
https://flk.npc.gov.cn/detail?id=2c90e5b96a292396016bac59e0f62ab9
原文节选
第十八条（节选）　登记有效期届满未签注的，由公安机关注销养犬登记证。
分句明示条件·完整前件与指定办理分支
-/
def check_1d38b14489e8_18 : Rule :=
  ⟨"登记有效期届满未签注的", "由公安机关注销养犬登记证", .assignment⟩
theorem rule_1d38b14489e8_18 (e : Evidence) :
    applyRule check_1d38b14489e8_18 e = result check_1d38b14489e8_18.mode ↔
      e.sameMatter = true ∧ e.applicable = .yes ∧ e.conditionFacts check_1d38b14489e8_18.condition = .yes ∧
      e.exceptionApplies = .no ∧ e.responseScope check_1d38b14489e8_18.response = .yes :=
  triggered_iff check_1d38b14489e8_18 e
example : tests check_1d38b14489e8_18 =
    [.assigned, .outside, .outside, .pending, .notTriggered, .pending,
     .exception, .pending, .outside, .pending, .notTriggered] := by rfl

/- 《济宁市养犬管理条例》
https://flk.npc.gov.cn/detail?id=2c90e5b96a292396016bac59e0f62ab9
原文节选
第四十五条（节选）　因违反本条例规定被没收犬只的，由公安机关注销养犬登记。
分句明示条件·完整前件与指定办理分支
-/
def check_1d38b14489e8_45 : Rule :=
  ⟨"因违反本条例规定被没收犬只的", "由公安机关注销养犬登记", .assignment⟩
theorem rule_1d38b14489e8_45 (e : Evidence) :
    applyRule check_1d38b14489e8_45 e = result check_1d38b14489e8_45.mode ↔
      e.sameMatter = true ∧ e.applicable = .yes ∧ e.conditionFacts check_1d38b14489e8_45.condition = .yes ∧
      e.exceptionApplies = .no ∧ e.responseScope check_1d38b14489e8_45.response = .yes :=
  triggered_iff check_1d38b14489e8_45 e
example : tests check_1d38b14489e8_45 =
    [.assigned, .outside, .outside, .pending, .notTriggered, .pending,
     .exception, .pending, .outside, .pending, .notTriggered] := by rfl

/- 《济宁市烟花爆竹燃放管理条例》
https://flk.npc.gov.cn/detail?id=ff808081736ba7420174422bdb0b00d9
原文节选
第十四条（节选）　重大节庆活动需举办焰火晚会或者其他大型焰火燃放活动的，主办单位应当向公安部门申请，经批准后方可实施。
分句明示条件·完整前件与应办分支
-/
def check_99903a929475_14 : Rule :=
  ⟨"重大节庆活动需举办焰火晚会或者其他大型焰火燃放活动的", "主办单位应当向公安部门申请，经批准后方可实施", .duty⟩
theorem rule_99903a929475_14 (e : Evidence) :
    applyRule check_99903a929475_14 e = result check_99903a929475_14.mode ↔
      e.sameMatter = true ∧ e.applicable = .yes ∧ e.conditionFacts check_99903a929475_14.condition = .yes ∧
      e.exceptionApplies = .no ∧ e.responseScope check_99903a929475_14.response = .yes :=
  triggered_iff check_99903a929475_14 e
example : tests check_99903a929475_14 =
    [.required, .outside, .outside, .pending, .notTriggered, .pending,
     .exception, .pending, .outside, .pending, .notTriggered] := by rfl

end LocalLaw.Supplement
