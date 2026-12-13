import LocalLaw.ConditionalRoutes

/- 仅判断完整条件成立时是否进入相应后件。前件内的否定、并列、择一、期限和交叉引用须整体核实。
适用主体、例外及后件的程序前提均另核。后件全文作为本分支的定位依据，仍须逐项核对其中的要求。
未触发不能反推出相反的实体结论。本模型不判断其他依据的效力。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.ConditionalRoutes

/- 《济宁市城镇容貌和环境卫生管理条例》
https://flk.npc.gov.cn/detail?id=ff8081817d4c44ae017d54a889df1836
原文节选
第十三条（节选）　所有人、使用人、管理人之间有管理责任约定的，从其约定。
完整前件与适用依据分支
-/
def check_4142b0dcd456_13 : Rule :=
  ⟨"所有人、使用人、管理人之间有管理责任约定的", "从其约定", .referral⟩
theorem rule_4142b0dcd456_13 (e : Evidence) :
    applyRule check_4142b0dcd456_13 e = result check_4142b0dcd456_13.mode ↔
      e.sameMatter = true ∧ e.applicable = .yes ∧ e.conditionFacts check_4142b0dcd456_13.condition = .yes ∧
      e.exceptionApplies = .no ∧ e.responseScope check_4142b0dcd456_13.response = .yes :=
  triggered_iff check_4142b0dcd456_13 e
example : tests check_4142b0dcd456_13 =
    [.referred, .outside, .outside, .pending, .notTriggered, .pending,
     .exception, .pending, .outside, .pending, .notTriggered] := by rfl

/- 《济宁市智慧城市促进条例》
https://flk.npc.gov.cn/detail?id=4028abcc6127779301612814ea82558d
原文节选
第七十条（节选）　违反本条例规定，市直部门、单位无法定事由拒不将原有系统向市智慧城市云数据平台迁移的，由有关机关对负有直接责任的主管人员和其他责任人员依法给予处分。
完整前件与指定办理分支
-/
def check_9749cb09df81_70 : Rule :=
  ⟨"违反本条例规定，市直部门、单位无法定事由拒不将原有系统向市智慧城市云数据平台迁移的", "由有关机关对负有直接责任的主管人员和其他责任人员依法给予处分", .assignment⟩
theorem rule_9749cb09df81_70 (e : Evidence) :
    applyRule check_9749cb09df81_70 e = result check_9749cb09df81_70.mode ↔
      e.sameMatter = true ∧ e.applicable = .yes ∧ e.conditionFacts check_9749cb09df81_70.condition = .yes ∧
      e.exceptionApplies = .no ∧ e.responseScope check_9749cb09df81_70.response = .yes :=
  triggered_iff check_9749cb09df81_70 e
example : tests check_9749cb09df81_70 =
    [.assigned, .outside, .outside, .pending, .notTriggered, .pending,
     .exception, .pending, .outside, .pending, .notTriggered] := by rfl

/- 《济宁市电梯安全条例》
https://flk.npc.gov.cn/detail?id=ff808181862ee02d0186352346721eec
原文节选
第十一条（节选）　电梯使用单位不明确的，由电梯所在地乡镇人民政府、街道办事处协调电梯所有权人确定电梯使用单位。
完整前件与指定办理分支
-/
def check_a42c22527636_11 : Rule :=
  ⟨"电梯使用单位不明确的", "由电梯所在地乡镇人民政府、街道办事处协调电梯所有权人确定电梯使用单位", .assignment⟩
theorem rule_a42c22527636_11 (e : Evidence) :
    applyRule check_a42c22527636_11 e = result check_a42c22527636_11.mode ↔
      e.sameMatter = true ∧ e.applicable = .yes ∧ e.conditionFacts check_a42c22527636_11.condition = .yes ∧
      e.exceptionApplies = .no ∧ e.responseScope check_a42c22527636_11.response = .yes :=
  triggered_iff check_a42c22527636_11 e
example : tests check_a42c22527636_11 =
    [.assigned, .outside, .outside, .pending, .notTriggered, .pending,
     .exception, .pending, .outside, .pending, .notTriggered] := by rfl

end LocalLaw.Supplement
