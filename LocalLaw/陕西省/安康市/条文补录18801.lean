import LocalLaw.ConditionalRoutes

/- 仅判断完整条件成立时是否进入相应后件。前件内的否定、并列、择一、期限和交叉引用须整体核实。
适用主体、例外及后件的程序前提均另核。后件全文作为本分支的定位依据，仍须逐项核对其中的要求。
未触发不能反推出相反的实体结论。本模型不判断其他依据的效力。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.ConditionalRoutes

/- 《安康市河道管理条例》
https://flk.npc.gov.cn/detail?id=ff808181927f127601943abc8346503a
原文节选
第二十二条（节选）　对已建成的壅水、阻水严重的桥梁、引道、管道、码头和不符合防洪安全要求的涵洞、水闸等建筑物，按照河道管理权限，由水行政主管部门根据国家规定的防洪标准提出处理意见，报同级人民政府批准，责成原建设单位限期改建或者拆除。
事项与原文指定办理方
-/
def check_37668a2b39dc_22 : Rule :=
  ⟨"对已建成的壅水、阻水严重的桥梁、引道、管道、码头和不符合防洪安全要求的涵洞、水闸等建筑物，按照河道管理权限，", "由水行政主管部门根据国家规定的防洪标准提出处理意见，报同级人民政府批准，责成原建设单位限期改建或者拆除", .assignment⟩
theorem rule_37668a2b39dc_22 (e : Evidence) :
    applyRule check_37668a2b39dc_22 e = result check_37668a2b39dc_22.mode ↔
      e.sameMatter = true ∧ e.applicable = .yes ∧ e.conditionFacts check_37668a2b39dc_22.condition = .yes ∧
      e.exceptionApplies = .no ∧ e.responseScope check_37668a2b39dc_22.response = .yes :=
  triggered_iff check_37668a2b39dc_22 e
example : tests check_37668a2b39dc_22 =
    [.assigned, .outside, .outside, .pending, .notTriggered, .pending,
     .exception, .pending, .outside, .pending, .notTriggered] := by rfl

end LocalLaw.Supplement
