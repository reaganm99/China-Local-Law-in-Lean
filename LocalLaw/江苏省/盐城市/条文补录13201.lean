import LocalLaw.ConditionalRoutes

/- 仅判断完整条件成立时是否进入相应后件。前件内的否定、并列、择一、期限和交叉引用须整体核实。
适用主体、例外及后件的程序前提均另核。后件全文作为本分支的定位依据，仍须逐项核对其中的要求。
未触发不能反推出相反的实体结论。本模型不判断其他依据的效力。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.ConditionalRoutes

/- 《盐城市制定地方性法规条例》
https://flk.npc.gov.cn/detail?id=ff8081818f19d70e018f61e41b975a77
原文节选
第二十六条（节选）　修改地方性法规的，还应当提交修改前后的对照文本。
完整前件与应办分支
-/
def check_3cc0e546483a_26 : Rule :=
  ⟨"修改地方性法规的", "还应当提交修改前后的对照文本", .duty⟩
theorem rule_3cc0e546483a_26 (e : Evidence) :
    applyRule check_3cc0e546483a_26 e = result check_3cc0e546483a_26.mode ↔
      e.sameMatter = true ∧ e.applicable = .yes ∧ e.conditionFacts check_3cc0e546483a_26.condition = .yes ∧
      e.exceptionApplies = .no ∧ e.responseScope check_3cc0e546483a_26.response = .yes :=
  triggered_iff check_3cc0e546483a_26 e
example : tests check_3cc0e546483a_26 =
    [.required, .outside, .outside, .pending, .notTriggered, .pending,
     .exception, .pending, .outside, .pending, .notTriggered] := by rfl

/- 《盐城市黄海湿地保护条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54ab801a084d7e3ed271c
原文节选
第二十一条（节选）　对未经批准改变黄海湿地用途的，由责任主体自行恢复，或者委托第三方机构进行恢复。
完整前件与指定办理分支
-/
def check_621d53efe274_21 : Rule :=
  ⟨"对未经批准改变黄海湿地用途的", "由责任主体自行恢复，或者委托第三方机构进行恢复", .assignment⟩
theorem rule_621d53efe274_21 (e : Evidence) :
    applyRule check_621d53efe274_21 e = result check_621d53efe274_21.mode ↔
      e.sameMatter = true ∧ e.applicable = .yes ∧ e.conditionFacts check_621d53efe274_21.condition = .yes ∧
      e.exceptionApplies = .no ∧ e.responseScope check_621d53efe274_21.response = .yes :=
  triggered_iff check_621d53efe274_21 e
example : tests check_621d53efe274_21 =
    [.assigned, .outside, .outside, .pending, .notTriggered, .pending,
     .exception, .pending, .outside, .pending, .notTriggered] := by rfl

end LocalLaw.Supplement
