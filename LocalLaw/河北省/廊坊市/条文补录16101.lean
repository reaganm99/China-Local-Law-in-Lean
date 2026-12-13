import LocalLaw.ConditionalRoutes

/- 仅判断完整条件成立时是否进入相应后件。前件内的否定、并列、择一、期限和交叉引用须整体核实。
适用主体、例外及后件的程序前提均另核。后件全文作为本分支的定位依据，仍须逐项核对其中的要求。
未触发不能反推出相反的实体结论。本模型不判断其他依据的效力。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.ConditionalRoutes

/- 《廊坊市志愿服务促进条例》
https://flk.npc.gov.cn/detail?id=ff8081818793d8520187b730f40850e2
原文节选
第三十八条（节选）　违反本条例规定，利用或者变相利用志愿服务组织、志愿者或者以志愿服务名义进行非法活动或者营利性活动的，由民政、市场监督管理、公安等部门依法查处。
分句明示条件·完整前件与指定办理分支
-/
def check_17ad3fe628fc_38 : Rule :=
  ⟨"违反本条例规定，利用或者变相利用志愿服务组织、志愿者或者以志愿服务名义进行非法活动或者营利性活动的", "由民政、市场监督管理、公安等部门依法查处", .assignment⟩
theorem rule_17ad3fe628fc_38 (e : Evidence) :
    applyRule check_17ad3fe628fc_38 e = result check_17ad3fe628fc_38.mode ↔
      e.sameMatter = true ∧ e.applicable = .yes ∧ e.conditionFacts check_17ad3fe628fc_38.condition = .yes ∧
      e.exceptionApplies = .no ∧ e.responseScope check_17ad3fe628fc_38.response = .yes :=
  triggered_iff check_17ad3fe628fc_38 e
example : tests check_17ad3fe628fc_38 =
    [.assigned, .outside, .outside, .pending, .notTriggered, .pending,
     .exception, .pending, .outside, .pending, .notTriggered] := by rfl

/- 《廊坊市文明行为促进条例》
https://flk.npc.gov.cn/detail?id=2c90e5b96c128b4c016daa6f02a03073
原文节选
第三十六条（节选）　驾驶机动车不避让执行紧急任务的消防车、救护车、工程救险车、警车等应急车辆，非紧急情况占用应急车道的，由公安机关按照相关法律法规的规定处罚。
分句明示条件·完整前件与指定办理分支
-/
def check_f0b9aacd1562_36 : Rule :=
  ⟨"驾驶机动车不避让执行紧急任务的消防车、救护车、工程救险车、警车等应急车辆，非紧急情况占用应急车道的", "由公安机关按照相关法律法规的规定处罚", .assignment⟩
theorem rule_f0b9aacd1562_36 (e : Evidence) :
    applyRule check_f0b9aacd1562_36 e = result check_f0b9aacd1562_36.mode ↔
      e.sameMatter = true ∧ e.applicable = .yes ∧ e.conditionFacts check_f0b9aacd1562_36.condition = .yes ∧
      e.exceptionApplies = .no ∧ e.responseScope check_f0b9aacd1562_36.response = .yes :=
  triggered_iff check_f0b9aacd1562_36 e
example : tests check_f0b9aacd1562_36 =
    [.assigned, .outside, .outside, .pending, .notTriggered, .pending,
     .exception, .pending, .outside, .pending, .notTriggered] := by rfl

end LocalLaw.Supplement
