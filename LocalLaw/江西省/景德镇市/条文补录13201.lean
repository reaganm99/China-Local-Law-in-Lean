import LocalLaw.ConditionalRoutes

/- 仅判断完整条件成立时是否进入相应后件。前件内的否定、并列、择一、期限和交叉引用须整体核实。
适用主体、例外及后件的程序前提均另核。后件全文作为本分支的定位依据，仍须逐项核对其中的要求。
未触发不能反推出相反的实体结论。本模型不判断其他依据的效力。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.ConditionalRoutes

/- 《“景德镇制”陶瓷保护条例》
https://flk.npc.gov.cn/detail?id=ff8081818f9594d6018fa9ae9518140a
原文节选
第十七条（节选）　生产经营主体通过电商平台开展“景德镇制”陶瓷网络交易活动的，应当在商品信息页面的显著位置展示“景德镇制”地理标志证明商标和“景德镇制”陶瓷专用标识。
完整前件与应办分支
-/
def check_efecfacbb795_17 : Rule :=
  ⟨"生产经营主体通过电商平台开展“景德镇制”陶瓷网络交易活动的", "应当在商品信息页面的显著位置展示“景德镇制”地理标志证明商标和“景德镇制”陶瓷专用标识", .duty⟩
theorem rule_efecfacbb795_17 (e : Evidence) :
    applyRule check_efecfacbb795_17 e = result check_efecfacbb795_17.mode ↔
      e.sameMatter = true ∧ e.applicable = .yes ∧ e.conditionFacts check_efecfacbb795_17.condition = .yes ∧
      e.exceptionApplies = .no ∧ e.responseScope check_efecfacbb795_17.response = .yes :=
  triggered_iff check_efecfacbb795_17 e
example : tests check_efecfacbb795_17 =
    [.required, .outside, .outside, .pending, .notTriggered, .pending,
     .exception, .pending, .outside, .pending, .notTriggered] := by rfl

end LocalLaw.Supplement
