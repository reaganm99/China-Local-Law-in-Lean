import LocalLaw.ConditionalRoutes

/- 仅判断完整条件成立时是否进入相应后件。前件内的否定、并列、择一、期限和交叉引用须整体核实。
适用主体、例外及后件的程序前提均另核。后件全文作为本分支的定位依据，仍须逐项核对其中的要求。
未触发不能反推出相反的实体结论。本模型不判断其他依据的效力。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.ConditionalRoutes

/- 《湛江市公园条例》
https://flk.npc.gov.cn/detail?id=2c90e5bb688822730168f07af75913b7
原文节选
第二十八条（节选）　未设有禁止性标志的公园，游人携带犬只进入的，应当由成年人采用锁链、绳索或者其他措施对犬只进行直接有效的束缚，并对所携带犬只的排泄物即时清理。
分句明示条件·完整前件与应办分支
-/
def check_ef5102b19337_28 : Rule :=
  ⟨"未设有禁止性标志的公园，游人携带犬只进入的", "应当由成年人采用锁链、绳索或者其他措施对犬只进行直接有效的束缚，并对所携带犬只的排泄物即时清理", .duty⟩
theorem rule_ef5102b19337_28 (e : Evidence) :
    applyRule check_ef5102b19337_28 e = result check_ef5102b19337_28.mode ↔
      e.sameMatter = true ∧ e.applicable = .yes ∧ e.conditionFacts check_ef5102b19337_28.condition = .yes ∧
      e.exceptionApplies = .no ∧ e.responseScope check_ef5102b19337_28.response = .yes :=
  triggered_iff check_ef5102b19337_28 e
example : tests check_ef5102b19337_28 =
    [.required, .outside, .outside, .pending, .notTriggered, .pending,
     .exception, .pending, .outside, .pending, .notTriggered] := by rfl

/- 《湛江市物业管理条例》
https://flk.npc.gov.cn/detail?id=ff80818199e72c4f019a75ed977a79c6
原文节选
第三十一条（节选）　原物业服务人未在约定或者规定期限内办理交接并退出物业管理区域的，业主委员会或者村（居）民委员会可以向物业所在地的乡镇人民政府、街道办事处、县（市、区）人民政府住房城乡建设主管部门报告，并向辖区内公安机关请求协助；
分句明示条件·完整前件与可选分支
-/
def check_fe565ba2ea69_31 : Rule :=
  ⟨"原物业服务人未在约定或者规定期限内办理交接并退出物业管理区域的", "业主委员会或者村（居）民委员会可以向物业所在地的乡镇人民政府、街道办事处、县（市、区）人民政府住房城乡建设主管部门报告，并向辖区内公安机关请求协助", .option⟩
theorem rule_fe565ba2ea69_31 (e : Evidence) :
    applyRule check_fe565ba2ea69_31 e = result check_fe565ba2ea69_31.mode ↔
      e.sameMatter = true ∧ e.applicable = .yes ∧ e.conditionFacts check_fe565ba2ea69_31.condition = .yes ∧
      e.exceptionApplies = .no ∧ e.responseScope check_fe565ba2ea69_31.response = .yes :=
  triggered_iff check_fe565ba2ea69_31 e
example : tests check_fe565ba2ea69_31 =
    [.possible, .outside, .outside, .pending, .notTriggered, .pending,
     .exception, .pending, .outside, .pending, .notTriggered] := by rfl

end LocalLaw.Supplement
