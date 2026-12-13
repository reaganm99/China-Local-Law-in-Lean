import LocalLaw.ConditionalRoutes

/- 仅判断完整条件成立时是否进入相应后件。前件内的否定、并列、择一、期限和交叉引用须整体核实。
适用主体、例外及后件的程序前提均另核。后件全文作为本分支的定位依据，仍须逐项核对其中的要求。
未触发不能反推出相反的实体结论。本模型不判断其他依据的效力。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.ConditionalRoutes

/- 《枣庄市电梯安全条例》
https://flk.npc.gov.cn/detail?id=ff8080816fbc57c101703c620aea5363
原文节选
第十五条（节选）　依法采用招标投标方式采购电梯的，招标人可以将电梯生产单位或者电梯代理商的信用情况、维护保养质量分级评定信息、产品性能、部件配置、主要零部件价格信息、售后服务能力、质量保证承诺、应急救援能力等作为电梯采购招标的条件。
条件或办理时点对应的完整前件与可选分支
-/
def check_89b9dfa76827_15 : Rule :=
  ⟨"依法采用招标投标方式采购电梯的", "招标人可以将电梯生产单位或者电梯代理商的信用情况、维护保养质量分级评定信息、产品性能、部件配置、主要零部件价格信息、售后服务能力、质量保证承诺、应急救援能力等作为电梯采购招标的条件", .option⟩
theorem rule_89b9dfa76827_15 (e : Evidence) :
    applyRule check_89b9dfa76827_15 e = result check_89b9dfa76827_15.mode ↔
      e.sameMatter = true ∧ e.applicable = .yes ∧ e.conditionFacts check_89b9dfa76827_15.condition = .yes ∧
      e.exceptionApplies = .no ∧ e.responseScope check_89b9dfa76827_15.response = .yes :=
  triggered_iff check_89b9dfa76827_15 e
example : tests check_89b9dfa76827_15 =
    [.possible, .outside, .outside, .pending, .notTriggered, .pending,
     .exception, .pending, .outside, .pending, .notTriggered] := by rfl

end LocalLaw.Supplement
