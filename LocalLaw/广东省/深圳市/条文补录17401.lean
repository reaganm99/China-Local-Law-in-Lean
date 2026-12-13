import LocalLaw.ConditionalRoutes

/- 仅判断完整条件成立时是否进入相应后件。前件内的否定、并列、择一、期限和交叉引用须整体核实。
适用主体、例外及后件的程序前提均另核。后件全文作为本分支的定位依据，仍须逐项核对其中的要求。
未触发不能反推出相反的实体结论。本模型不判断其他依据的效力。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.ConditionalRoutes

/- 《深圳市停车场规划建设和机动车停放管理条例》
https://flk.npc.gov.cn/detail?id=ff8081818e750bc6018e88ed5ab86455
原文节选
第四十条（节选）　停车场产权为业主共有或者停车位产权属业主个人所有的，由业主委员会或者业主个人委托住宅区停车场管理单位管理；
条件或办理时点对应的完整前件与指定办理分支
-/
def check_e77d893e5646_40 : Rule :=
  ⟨"停车场产权为业主共有或者停车位产权属业主个人所有的", "由业主委员会或者业主个人委托住宅区停车场管理单位管理", .assignment⟩
theorem rule_e77d893e5646_40 (e : Evidence) :
    applyRule check_e77d893e5646_40 e = result check_e77d893e5646_40.mode ↔
      e.sameMatter = true ∧ e.applicable = .yes ∧ e.conditionFacts check_e77d893e5646_40.condition = .yes ∧
      e.exceptionApplies = .no ∧ e.responseScope check_e77d893e5646_40.response = .yes :=
  triggered_iff check_e77d893e5646_40 e
example : tests check_e77d893e5646_40 =
    [.assigned, .outside, .outside, .pending, .notTriggered, .pending,
     .exception, .pending, .outside, .pending, .notTriggered] := by rfl

/- 《深圳市员工工资支付条例》
https://flk.npc.gov.cn/detail?id=ff8081819b697249019bc4885b332ea9
原文节选
第三十一条（节选）　员工涉嫌违法犯罪被依法采取限制人身自由的强制措施或者受到限制人身自由的行政处罚的，用人单位可以不支付其被限制人身自由期间的工资。
条件或办理时点对应的完整前件与可选分支
-/
def check_6ddc9235b69d_31 : Rule :=
  ⟨"员工涉嫌违法犯罪被依法采取限制人身自由的强制措施或者受到限制人身自由的行政处罚的", "用人单位可以不支付其被限制人身自由期间的工资", .option⟩
theorem rule_6ddc9235b69d_31 (e : Evidence) :
    applyRule check_6ddc9235b69d_31 e = result check_6ddc9235b69d_31.mode ↔
      e.sameMatter = true ∧ e.applicable = .yes ∧ e.conditionFacts check_6ddc9235b69d_31.condition = .yes ∧
      e.exceptionApplies = .no ∧ e.responseScope check_6ddc9235b69d_31.response = .yes :=
  triggered_iff check_6ddc9235b69d_31 e
example : tests check_6ddc9235b69d_31 =
    [.possible, .outside, .outside, .pending, .notTriggered, .pending,
     .exception, .pending, .outside, .pending, .notTriggered] := by rfl

/- 《深圳市第26届世界夏季大学生运动会知识产权保护规定》
https://flk.npc.gov.cn/detail?id=ff808081736bb19d01740aab38bd5224
原文节选
第十五条（节选）　进出口货物涉嫌侵犯深圳大运会知识产权的，由海关依法查处。
条件或办理时点对应的完整前件与指定办理分支
-/
def check_dfaa6934c8e3_15 : Rule :=
  ⟨"进出口货物涉嫌侵犯深圳大运会知识产权的", "由海关依法查处", .assignment⟩
theorem rule_dfaa6934c8e3_15 (e : Evidence) :
    applyRule check_dfaa6934c8e3_15 e = result check_dfaa6934c8e3_15.mode ↔
      e.sameMatter = true ∧ e.applicable = .yes ∧ e.conditionFacts check_dfaa6934c8e3_15.condition = .yes ∧
      e.exceptionApplies = .no ∧ e.responseScope check_dfaa6934c8e3_15.response = .yes :=
  triggered_iff check_dfaa6934c8e3_15 e
example : tests check_dfaa6934c8e3_15 =
    [.assigned, .outside, .outside, .pending, .notTriggered, .pending,
     .exception, .pending, .outside, .pending, .notTriggered] := by rfl

end LocalLaw.Supplement
