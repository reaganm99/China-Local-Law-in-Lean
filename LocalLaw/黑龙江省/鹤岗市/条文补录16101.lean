import LocalLaw.ConditionalRoutes

/- 仅判断完整条件成立时是否进入相应后件。前件内的否定、并列、择一、期限和交叉引用须整体核实。
适用主体、例外及后件的程序前提均另核。后件全文作为本分支的定位依据，仍须逐项核对其中的要求。
未触发不能反推出相反的实体结论。本模型不判断其他依据的效力。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.ConditionalRoutes

/- 《鹤岗市文明祭祀条例》
https://flk.npc.gov.cn/detail?id=ff808181a0bc9b0a01a143c9478e6484
原文节选
第十一条（节选）　森林草原防火期内，在森林防火区和草原野外焚烧祭祀用品的，由林业和草原行政管理部门责令停止违法行为，依据相关法律法规处理。
分句明示条件·完整前件与指定办理分支
-/
def check_c876273e193c_11 : Rule :=
  ⟨"森林草原防火期内，在森林防火区和草原野外焚烧祭祀用品的", "由林业和草原行政管理部门责令停止违法行为，依据相关法律法规处理", .assignment⟩
theorem rule_c876273e193c_11 (e : Evidence) :
    applyRule check_c876273e193c_11 e = result check_c876273e193c_11.mode ↔
      e.sameMatter = true ∧ e.applicable = .yes ∧ e.conditionFacts check_c876273e193c_11.condition = .yes ∧
      e.exceptionApplies = .no ∧ e.responseScope check_c876273e193c_11.response = .yes :=
  triggered_iff check_c876273e193c_11 e
example : tests check_c876273e193c_11 =
    [.assigned, .outside, .outside, .pending, .notTriggered, .pending,
     .exception, .pending, .outside, .pending, .notTriggered] := by rfl

end LocalLaw.Supplement
