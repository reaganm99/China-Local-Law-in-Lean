import LocalLaw.ConditionalRoutes

/- 仅判断完整条件成立时是否进入相应后件。前件内的否定、并列、择一、期限和交叉引用须整体核实。
适用主体、例外及后件的程序前提均另核。后件全文作为本分支的定位依据，仍须逐项核对其中的要求。
未触发不能反推出相反的实体结论。本模型不判断其他依据的效力。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.ConditionalRoutes

/- 《包头市专业技术人员继续教育条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127d5cf4c14ce
原文节选
第十七条（节选）　专业技术人员未按规定完成继续教育任务或者违反继续教育的法律、法规和规定，由其所在单位视情节轻重予以说服动员，批评教育，追还单位支付的学习费用，直至缓聘、解聘其专业技术职务。
事项与原文指定办理方
-/
def check_5b2e5c24f544_17 : Rule :=
  ⟨"专业技术人员未按规定完成继续教育任务或者违反继续教育的法律、法规和规定，", "由其所在单位视情节轻重予以说服动员，批评教育，追还单位支付的学习费用，直至缓聘、解聘其专业技术职务", .assignment⟩
theorem rule_5b2e5c24f544_17 (e : Evidence) :
    applyRule check_5b2e5c24f544_17 e = result check_5b2e5c24f544_17.mode ↔
      e.sameMatter = true ∧ e.applicable = .yes ∧ e.conditionFacts check_5b2e5c24f544_17.condition = .yes ∧
      e.exceptionApplies = .no ∧ e.responseScope check_5b2e5c24f544_17.response = .yes :=
  triggered_iff check_5b2e5c24f544_17 e
example : tests check_5b2e5c24f544_17 =
    [.assigned, .outside, .outside, .pending, .notTriggered, .pending,
     .exception, .pending, .outside, .pending, .notTriggered] := by rfl

/- 《包头市市政设施管理条例》
https://flk.npc.gov.cn/detail?id=ff8081819cf9f6cf019dad9a3964171f
原文节选
第六十四条（节选）　本条例的行政处罚由具有市政设施管理行政处罚权的部门按照职责实施。
事项与原文指定办理方
-/
def check_2adbdcce9b70_64 : Rule :=
  ⟨"本条例的行政处罚", "由具有市政设施管理行政处罚权的部门按照职责实施", .assignment⟩
theorem rule_2adbdcce9b70_64 (e : Evidence) :
    applyRule check_2adbdcce9b70_64 e = result check_2adbdcce9b70_64.mode ↔
      e.sameMatter = true ∧ e.applicable = .yes ∧ e.conditionFacts check_2adbdcce9b70_64.condition = .yes ∧
      e.exceptionApplies = .no ∧ e.responseScope check_2adbdcce9b70_64.response = .yes :=
  triggered_iff check_2adbdcce9b70_64 e
example : tests check_2adbdcce9b70_64 =
    [.assigned, .outside, .outside, .pending, .notTriggered, .pending,
     .exception, .pending, .outside, .pending, .notTriggered] := by rfl

end LocalLaw.Supplement
