import LocalLaw.ConditionalRoutes

/- 仅判断完整条件成立时是否进入相应后件。前件内的否定、并列、择一、期限和交叉引用须整体核实。
适用主体、例外及后件的程序前提均另核。后件全文作为本分支的定位依据，仍须逐项核对其中的要求。
未触发不能反推出相反的实体结论。本模型不判断其他依据的效力。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.ConditionalRoutes

/- 《茂名市畜禽养殖污染防治条例》
https://flk.npc.gov.cn/detail?id=ff808181a1cf000801a20b96452f1ba2
原文节选
第三十二条（节选）　在城市公共场所及乡村等陆域发现病死畜禽的，由所在地镇人民政府、街道办事处负责收集处理；
分句明示条件·完整前件与指定办理分支
-/
def check_4f70fd66c3ac_32 : Rule :=
  ⟨"在城市公共场所及乡村等陆域发现病死畜禽的", "由所在地镇人民政府、街道办事处负责收集处理", .assignment⟩
theorem rule_4f70fd66c3ac_32 (e : Evidence) :
    applyRule check_4f70fd66c3ac_32 e = result check_4f70fd66c3ac_32.mode ↔
      e.sameMatter = true ∧ e.applicable = .yes ∧ e.conditionFacts check_4f70fd66c3ac_32.condition = .yes ∧
      e.exceptionApplies = .no ∧ e.responseScope check_4f70fd66c3ac_32.response = .yes :=
  triggered_iff check_4f70fd66c3ac_32 e
example : tests check_4f70fd66c3ac_32 =
    [.assigned, .outside, .outside, .pending, .notTriggered, .pending,
     .exception, .pending, .outside, .pending, .notTriggered] := by rfl

end LocalLaw.Supplement
