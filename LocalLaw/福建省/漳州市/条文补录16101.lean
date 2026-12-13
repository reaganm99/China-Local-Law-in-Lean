import LocalLaw.ConditionalRoutes

/- 仅判断完整条件成立时是否进入相应后件。前件内的否定、并列、择一、期限和交叉引用须整体核实。
适用主体、例外及后件的程序前提均另核。后件全文作为本分支的定位依据，仍须逐项核对其中的要求。
未触发不能反推出相反的实体结论。本模型不判断其他依据的效力。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.ConditionalRoutes

/- 《漳州古城保护条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff541ea01a047d29a420f4d
原文节选
第二十条（节选）　确因保护需要，无法按照相关标准和规范设置的，由所在地消防救援机构会同住房和城乡建设等有关部门制定相应的消防保障方案。
分句明示条件·完整前件与指定办理分支
-/
def check_ee2e672cd247_20 : Rule :=
  ⟨"确因保护需要，无法按照相关标准和规范设置的", "由所在地消防救援机构会同住房和城乡建设等有关部门制定相应的消防保障方案", .assignment⟩
theorem rule_ee2e672cd247_20 (e : Evidence) :
    applyRule check_ee2e672cd247_20 e = result check_ee2e672cd247_20.mode ↔
      e.sameMatter = true ∧ e.applicable = .yes ∧ e.conditionFacts check_ee2e672cd247_20.condition = .yes ∧
      e.exceptionApplies = .no ∧ e.responseScope check_ee2e672cd247_20.response = .yes :=
  triggered_iff check_ee2e672cd247_20 e
example : tests check_ee2e672cd247_20 =
    [.assigned, .outside, .outside, .pending, .notTriggered, .pending,
     .exception, .pending, .outside, .pending, .notTriggered] := by rfl

/- 《漳州市市容和环境卫生“门前三包”责任区管理若干规定》
https://flk.npc.gov.cn/detail?id=ff8081819ff54ab801a047cc0266020b
原文节选
第二十条（节选）　单位或者个人在责任区内的机动车未有序停放在公安机关交通管理部门划定的停放点的，由市、区城市管理行政执法部门或者市、县（区）公安机关交通管理部门依法给予处罚。
分句明示条件·完整前件与指定办理分支
-/
def check_9f76b7a09ac8_20 : Rule :=
  ⟨"单位或者个人在责任区内的机动车未有序停放在公安机关交通管理部门划定的停放点的", "由市、区城市管理行政执法部门或者市、县（区）公安机关交通管理部门依法给予处罚", .assignment⟩
theorem rule_9f76b7a09ac8_20 (e : Evidence) :
    applyRule check_9f76b7a09ac8_20 e = result check_9f76b7a09ac8_20.mode ↔
      e.sameMatter = true ∧ e.applicable = .yes ∧ e.conditionFacts check_9f76b7a09ac8_20.condition = .yes ∧
      e.exceptionApplies = .no ∧ e.responseScope check_9f76b7a09ac8_20.response = .yes :=
  triggered_iff check_9f76b7a09ac8_20 e
example : tests check_9f76b7a09ac8_20 =
    [.assigned, .outside, .outside, .pending, .notTriggered, .pending,
     .exception, .pending, .outside, .pending, .notTriggered] := by rfl

end LocalLaw.Supplement
