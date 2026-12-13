import LocalLaw.ConditionalRoutes

/- 仅判断完整条件成立时是否进入相应后件。前件内的否定、并列、择一、期限和交叉引用须整体核实。
适用主体、例外及后件的程序前提均另核。后件全文作为本分支的定位依据，仍须逐项核对其中的要求。
未触发不能反推出相反的实体结论。本模型不判断其他依据的效力。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.ConditionalRoutes

/- 《长治市海绵城市建设管理条例》
https://flk.npc.gov.cn/detail?id=ff80818187c29620018831b96aa22434
原文节选
第二十一条（节选）　海绵城市建设设施设备在国家规定及合同约定的保修期限和保修范围的，由建设单位或者合同约定的单位负责运行维护管理；
分句明示条件·完整前件与指定办理分支
-/
def check_f0ec535b201b_21 : Rule :=
  ⟨"海绵城市建设设施设备在国家规定及合同约定的保修期限和保修范围的", "由建设单位或者合同约定的单位负责运行维护管理", .assignment⟩
theorem rule_f0ec535b201b_21 (e : Evidence) :
    applyRule check_f0ec535b201b_21 e = result check_f0ec535b201b_21.mode ↔
      e.sameMatter = true ∧ e.applicable = .yes ∧ e.conditionFacts check_f0ec535b201b_21.condition = .yes ∧
      e.exceptionApplies = .no ∧ e.responseScope check_f0ec535b201b_21.response = .yes :=
  triggered_iff check_f0ec535b201b_21 e
example : tests check_f0ec535b201b_21 =
    [.assigned, .outside, .outside, .pending, .notTriggered, .pending,
     .exception, .pending, .outside, .pending, .notTriggered] := by rfl

end LocalLaw.Supplement
