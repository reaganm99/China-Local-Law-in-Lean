import LocalLaw.ConditionalRoutes

/- 仅判断完整条件成立时是否进入相应后件。前件内的否定、并列、择一、期限和交叉引用须整体核实。
适用主体、例外及后件的程序前提均另核。后件全文作为本分支的定位依据，仍须逐项核对其中的要求。
未触发不能反推出相反的实体结论。本模型不判断其他依据的效力。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.ConditionalRoutes

/- 《合肥市中小学校学生人身伤害事故预防与处理条例》
https://flk.npc.gov.cn/detail?id=ff8080816ecb2302016ecfef18f71bb1
原文节选
第三十六条（节选）　教育行政主管部门或者其他有关部门未履行相应职责，对学生人身伤害事故的发生负有责任的，或者在学生人身伤害事故调查处理中滥用职权、玩忽职守的，对直接负责的主管人员和其他直接责任人员由其所在单位或者上级机关给予行政或者纪律处分。
事项与原文指定办理方
-/
def check_44043b58d5e1_36 : Rule :=
  ⟨"教育行政主管部门或者其他有关部门未履行相应职责，对学生人身伤害事故的发生负有责任的，或者在学生人身伤害事故调查处理中滥用职权、玩忽职守的，对直接负责的主管人员和其他直接责任人员", "由其所在单位或者上级机关给予行政或者纪律处分", .assignment⟩
theorem rule_44043b58d5e1_36 (e : Evidence) :
    applyRule check_44043b58d5e1_36 e = result check_44043b58d5e1_36.mode ↔
      e.sameMatter = true ∧ e.applicable = .yes ∧ e.conditionFacts check_44043b58d5e1_36.condition = .yes ∧
      e.exceptionApplies = .no ∧ e.responseScope check_44043b58d5e1_36.response = .yes :=
  triggered_iff check_44043b58d5e1_36 e
example : tests check_44043b58d5e1_36 =
    [.assigned, .outside, .outside, .pending, .notTriggered, .pending,
     .exception, .pending, .outside, .pending, .notTriggered] := by rfl

/- 《合肥市市政设施管理条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161283f6f0c7eea
原文节选
第二十八条（节选）　经市政府批准的道路临时停车场设置方案，由市公安机关交通管理部门会同市政管理部门组织实施。
事项与原文指定办理方
-/
def check_bf2c6b460b4e_28 : Rule :=
  ⟨"经市政府批准的道路临时停车场设置方案，", "由市公安机关交通管理部门会同市政管理部门组织实施", .assignment⟩
theorem rule_bf2c6b460b4e_28 (e : Evidence) :
    applyRule check_bf2c6b460b4e_28 e = result check_bf2c6b460b4e_28.mode ↔
      e.sameMatter = true ∧ e.applicable = .yes ∧ e.conditionFacts check_bf2c6b460b4e_28.condition = .yes ∧
      e.exceptionApplies = .no ∧ e.responseScope check_bf2c6b460b4e_28.response = .yes :=
  triggered_iff check_bf2c6b460b4e_28 e
example : tests check_bf2c6b460b4e_28 =
    [.assigned, .outside, .outside, .pending, .notTriggered, .pending,
     .exception, .pending, .outside, .pending, .notTriggered] := by rfl

/- 《合肥市社会治安综合治理条例》
https://flk.npc.gov.cn/detail?id=4028abcc6127779301612845a43a04e3
原文节选
第三条（节选）　社会治安综合治理工作，由市人民政府统一组织实施。
事项与原文指定办理方
-/
def check_4938627d94e0_3 : Rule :=
  ⟨"社会治安综合治理工作，", "由市人民政府统一组织实施", .assignment⟩
theorem rule_4938627d94e0_3 (e : Evidence) :
    applyRule check_4938627d94e0_3 e = result check_4938627d94e0_3.mode ↔
      e.sameMatter = true ∧ e.applicable = .yes ∧ e.conditionFacts check_4938627d94e0_3.condition = .yes ∧
      e.exceptionApplies = .no ∧ e.responseScope check_4938627d94e0_3.response = .yes :=
  triggered_iff check_4938627d94e0_3 e
example : tests check_4938627d94e0_3 =
    [.assigned, .outside, .outside, .pending, .notTriggered, .pending,
     .exception, .pending, .outside, .pending, .notTriggered] := by rfl

end LocalLaw.Supplement
