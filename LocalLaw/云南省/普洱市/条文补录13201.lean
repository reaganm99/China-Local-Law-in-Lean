import LocalLaw.ConditionalRoutes

/- 仅判断完整条件成立时是否进入相应后件。前件内的否定、并列、择一、期限和交叉引用须整体核实。
适用主体、例外及后件的程序前提均另核。后件全文作为本分支的定位依据，仍须逐项核对其中的要求。
未触发不能反推出相反的实体结论。本模型不判断其他依据的效力。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.ConditionalRoutes

/- 《普洱市景迈山古茶林文化景观保护条例》
https://flk.npc.gov.cn/detail?id=ff808181842c261c0185767926541cd4
原文节选
第十七条（节选）　文化景观保护区内的古茶树和建筑物所有权人不明的，由古茶树和建筑物所在地村民委员会代为履行管护责任。
完整前件与指定办理分支
-/
def check_a29d372d04ca_17 : Rule :=
  ⟨"文化景观保护区内的古茶树和建筑物所有权人不明的", "由古茶树和建筑物所在地村民委员会代为履行管护责任", .assignment⟩
theorem rule_a29d372d04ca_17 (e : Evidence) :
    applyRule check_a29d372d04ca_17 e = result check_a29d372d04ca_17.mode ↔
      e.sameMatter = true ∧ e.applicable = .yes ∧ e.conditionFacts check_a29d372d04ca_17.condition = .yes ∧
      e.exceptionApplies = .no ∧ e.responseScope check_a29d372d04ca_17.response = .yes :=
  triggered_iff check_a29d372d04ca_17 e
example : tests check_a29d372d04ca_17 =
    [.assigned, .outside, .outside, .pending, .notTriggered, .pending,
     .exception, .pending, .outside, .pending, .notTriggered] := by rfl

end LocalLaw.Supplement
