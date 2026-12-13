import LocalLaw.ConditionalRoutes

/- 仅判断完整条件成立时是否进入相应后件。前件内的否定、并列、择一、期限和交叉引用须整体核实。
适用主体、例外及后件的程序前提均另核。后件全文作为本分支的定位依据，仍须逐项核对其中的要求。
未触发不能反推出相反的实体结论。本模型不判断其他依据的效力。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.ConditionalRoutes

/- 《乌鲁木齐市机动车停车场管理条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016128034bd444f7
原文节选
第十四条（节选）　单位和个人利用待建土地、自用场地开办临时公共停车场的，应向市城市管理委员会提出申请，由市城市管理委员会会同市公安机关交通管理部门在10个工作日内作出审批决定。
事项与原文指定办理方
-/
def check_3d742c8d7643_14 : Rule :=
  ⟨"单位和个人利用待建土地、自用场地开办临时公共停车场的，应向市城市管理委员会提出申请，", "由市城市管理委员会会同市公安机关交通管理部门在10个工作日内作出审批决定", .assignment⟩
theorem rule_3d742c8d7643_14 (e : Evidence) :
    applyRule check_3d742c8d7643_14 e = result check_3d742c8d7643_14.mode ↔
      e.sameMatter = true ∧ e.applicable = .yes ∧ e.conditionFacts check_3d742c8d7643_14.condition = .yes ∧
      e.exceptionApplies = .no ∧ e.responseScope check_3d742c8d7643_14.response = .yes :=
  triggered_iff check_3d742c8d7643_14 e
example : tests check_3d742c8d7643_14 =
    [.assigned, .outside, .outside, .pending, .notTriggered, .pending,
     .exception, .pending, .outside, .pending, .notTriggered] := by rfl

end LocalLaw.Supplement
