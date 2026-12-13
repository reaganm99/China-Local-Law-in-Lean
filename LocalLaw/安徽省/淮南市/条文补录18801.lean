import LocalLaw.ConditionalRoutes

/- 仅判断完整条件成立时是否进入相应后件。前件内的否定、并列、择一、期限和交叉引用须整体核实。
适用主体、例外及后件的程序前提均另核。后件全文作为本分支的定位依据，仍须逐项核对其中的要求。
未触发不能反推出相反的实体结论。本模型不判断其他依据的效力。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.ConditionalRoutes

/- 《淮南市中小学校学生人身伤害事故预防与处理条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127ea3fee29b8
原文节选
第三十七条（节选）　教育、公安、卫生、质量监督、食品药品监督管理等部门未履行相应职责，对学生人身伤害事故的发生负有责任的，或者在学生人身伤害事故调查处理中滥用职权、玩忽职守的，对直接负责的主管人员和其他直接责任人员由其所在单位或者上级机关给予行政处分。
事项与原文指定办理方
-/
def check_328fb01f80c8_37 : Rule :=
  ⟨"教育、公安、卫生、质量监督、食品药品监督管理等部门未履行相应职责，对学生人身伤害事故的发生负有责任的，或者在学生人身伤害事故调查处理中滥用职权、玩忽职守的，对直接负责的主管人员和其他直接责任人员", "由其所在单位或者上级机关给予行政处分", .assignment⟩
theorem rule_328fb01f80c8_37 (e : Evidence) :
    applyRule check_328fb01f80c8_37 e = result check_328fb01f80c8_37.mode ↔
      e.sameMatter = true ∧ e.applicable = .yes ∧ e.conditionFacts check_328fb01f80c8_37.condition = .yes ∧
      e.exceptionApplies = .no ∧ e.responseScope check_328fb01f80c8_37.response = .yes :=
  triggered_iff check_328fb01f80c8_37 e
example : tests check_328fb01f80c8_37 =
    [.assigned, .outside, .outside, .pending, .notTriggered, .pending,
     .exception, .pending, .outside, .pending, .notTriggered] := by rfl

end LocalLaw.Supplement
