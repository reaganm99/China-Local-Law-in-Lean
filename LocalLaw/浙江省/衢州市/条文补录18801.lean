import LocalLaw.ConditionalRoutes

/- 仅判断完整条件成立时是否进入相应后件。前件内的否定、并列、择一、期限和交叉引用须整体核实。
适用主体、例外及后件的程序前提均另核。后件全文作为本分支的定位依据，仍须逐项核对其中的要求。
未触发不能反推出相反的实体结论。本模型不判断其他依据的效力。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.ConditionalRoutes

/- 《衢州市城乡网格化服务管理条例》
https://flk.npc.gov.cn/detail?id=ff8080816fbc57c101709a828a5b2a9b
原文节选
第十二条（节选）　网格指导员一般由乡（镇）、街道驻村、社区干部或者负责联系村、社区的市、县（市、区）国家机关干部兼任。
事项与原文指定办理方
-/
def check_5846782de0c8_12 : Rule :=
  ⟨"网格指导员一般", "由乡（镇）、街道驻村、社区干部或者负责联系村、社区的市、县（市、区）国家机关干部兼任", .assignment⟩
theorem rule_5846782de0c8_12 (e : Evidence) :
    applyRule check_5846782de0c8_12 e = result check_5846782de0c8_12.mode ↔
      e.sameMatter = true ∧ e.applicable = .yes ∧ e.conditionFacts check_5846782de0c8_12.condition = .yes ∧
      e.exceptionApplies = .no ∧ e.responseScope check_5846782de0c8_12.response = .yes :=
  triggered_iff check_5846782de0c8_12 e
example : tests check_5846782de0c8_12 =
    [.assigned, .outside, .outside, .pending, .notTriggered, .pending,
     .exception, .pending, .outside, .pending, .notTriggered] := by rfl

end LocalLaw.Supplement
