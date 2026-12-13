import LocalLaw.ConditionalRoutes

/- 仅判断完整条件成立时是否进入相应后件。前件内的否定、并列、择一、期限和交叉引用须整体核实。
适用主体、例外及后件的程序前提均另核。后件全文作为本分支的定位依据，仍须逐项核对其中的要求。
未触发不能反推出相反的实体结论。本模型不判断其他依据的效力。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.ConditionalRoutes

/- 《杭州之江国家旅游度假区条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161285cb59e1bf1
原文节选
第十二条（节选）　度假区内国税、外汇管理、海关、进出口商品检验等业务工作均由有关部门或其设在度假区的派出机构、分支机构办理。
事项与原文指定办理方
-/
def check_c878bac02b72_12 : Rule :=
  ⟨"度假区内国税、外汇管理、海关、进出口商品检验等业务工作均", "由有关部门或其设在度假区的派出机构、分支机构办理", .assignment⟩
theorem rule_c878bac02b72_12 (e : Evidence) :
    applyRule check_c878bac02b72_12 e = result check_c878bac02b72_12.mode ↔
      e.sameMatter = true ∧ e.applicable = .yes ∧ e.conditionFacts check_c878bac02b72_12.condition = .yes ∧
      e.exceptionApplies = .no ∧ e.responseScope check_c878bac02b72_12.response = .yes :=
  triggered_iff check_c878bac02b72_12 e
example : tests check_c878bac02b72_12 =
    [.assigned, .outside, .outside, .pending, .notTriggered, .pending,
     .exception, .pending, .outside, .pending, .notTriggered] := by rfl

/- 《杭州市公共汽车客运管理条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127ecbb722c79
原文节选
第九条（节选）　市区范围内的公共汽车客运专项规划由市交通运输主管部门会同市城乡规划、发展改革、公安、建设、城管、国土资源等行政管理部门组织编制，报市人民政府批准后实施；
事项与原文指定办理方
-/
def check_817154cf3755_9 : Rule :=
  ⟨"市区范围内的公共汽车客运专项规划", "由市交通运输主管部门会同市城乡规划、发展改革、公安、建设、城管、国土资源等行政管理部门组织编制，报市人民政府批准后实施", .assignment⟩
theorem rule_817154cf3755_9 (e : Evidence) :
    applyRule check_817154cf3755_9 e = result check_817154cf3755_9.mode ↔
      e.sameMatter = true ∧ e.applicable = .yes ∧ e.conditionFacts check_817154cf3755_9.condition = .yes ∧
      e.exceptionApplies = .no ∧ e.responseScope check_817154cf3755_9.response = .yes :=
  triggered_iff check_817154cf3755_9 e
example : tests check_817154cf3755_9 =
    [.assigned, .outside, .outside, .pending, .notTriggered, .pending,
     .exception, .pending, .outside, .pending, .notTriggered] := by rfl

/- 《杭州市地名管理办法》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127f8412438d5
原文节选
第二十四条（节选）　本办法实施前已经使用的地名经过清理整顿，由市地名主管部门汇编入《地名录》。
事项与原文指定办理方
-/
def check_de0b118bafec_24 : Rule :=
  ⟨"本办法实施前已经使用的地名经过清理整顿，", "由市地名主管部门汇编入《地名录》", .assignment⟩
theorem rule_de0b118bafec_24 (e : Evidence) :
    applyRule check_de0b118bafec_24 e = result check_de0b118bafec_24.mode ↔
      e.sameMatter = true ∧ e.applicable = .yes ∧ e.conditionFacts check_de0b118bafec_24.condition = .yes ∧
      e.exceptionApplies = .no ∧ e.responseScope check_de0b118bafec_24.response = .yes :=
  triggered_iff check_de0b118bafec_24 e
example : tests check_de0b118bafec_24 =
    [.assigned, .outside, .outside, .pending, .notTriggered, .pending,
     .exception, .pending, .outside, .pending, .notTriggered] := by rfl

end LocalLaw.Supplement
