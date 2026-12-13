import LocalLaw.ConditionalRoutes

/- 仅判断完整条件成立时是否进入相应后件。前件内的否定、并列、择一、期限和交叉引用须整体核实。
适用主体、例外及后件的程序前提均另核。后件全文作为本分支的定位依据，仍须逐项核对其中的要求。
未触发不能反推出相反的实体结论。本模型不判断其他依据的效力。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.ConditionalRoutes

/- 《江苏省不动产登记条例》
https://flk.npc.gov.cn/detail?id=ff808081752b7d430176d16987b1575d
原文节选
第八十条（节选）　申请在建建筑物抵押权变更、转移、注销登记的，当事人应当提供不动产登记证明或者他项权利证书和在建建筑物抵押权发生变更、转移或者消灭的证明等材料。
完整前件与应办分支
-/
def check_4b6702646b86_80 : Rule :=
  ⟨"申请在建建筑物抵押权变更、转移、注销登记的", "当事人应当提供不动产登记证明或者他项权利证书和在建建筑物抵押权发生变更、转移或者消灭的证明等材料", .duty⟩
theorem rule_4b6702646b86_80 (e : Evidence) :
    applyRule check_4b6702646b86_80 e = result check_4b6702646b86_80.mode ↔
      e.sameMatter = true ∧ e.applicable = .yes ∧ e.conditionFacts check_4b6702646b86_80.condition = .yes ∧
      e.exceptionApplies = .no ∧ e.responseScope check_4b6702646b86_80.response = .yes :=
  triggered_iff check_4b6702646b86_80 e
example : tests check_4b6702646b86_80 =
    [.required, .outside, .outside, .pending, .notTriggered, .pending,
     .exception, .pending, .outside, .pending, .notTriggered] := by rfl

/- 《江苏省人口与计划生育条例》
https://flk.npc.gov.cn/detail?id=ff8081817cbae136017cc5c625bc3449
原文节选
第四十一条（节选）　经劳动鉴定委员会鉴定，完全丧失劳动能力的，由单位和当地人民政府帮助其安排好生产和生活。
完整前件与指定办理分支
-/
def check_eb2e8e50a99c_41 : Rule :=
  ⟨"经劳动鉴定委员会鉴定，完全丧失劳动能力的", "由单位和当地人民政府帮助其安排好生产和生活", .assignment⟩
theorem rule_eb2e8e50a99c_41 (e : Evidence) :
    applyRule check_eb2e8e50a99c_41 e = result check_eb2e8e50a99c_41.mode ↔
      e.sameMatter = true ∧ e.applicable = .yes ∧ e.conditionFacts check_eb2e8e50a99c_41.condition = .yes ∧
      e.exceptionApplies = .no ∧ e.responseScope check_eb2e8e50a99c_41.response = .yes :=
  triggered_iff check_eb2e8e50a99c_41 e
example : tests check_eb2e8e50a99c_41 =
    [.assigned, .outside, .outside, .pending, .notTriggered, .pending,
     .exception, .pending, .outside, .pending, .notTriggered] := by rfl

/- 《江苏省建筑市场管理条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161283556577552
原文节选
第五十一条（节选）　发包人违反本条例规定，不按合同约定及时支付工程价款的，承包人可以催告发包人在合理期限内支付价款。
完整前件与可选分支
-/
def check_1c8035c2d78a_51 : Rule :=
  ⟨"发包人违反本条例规定，不按合同约定及时支付工程价款的", "承包人可以催告发包人在合理期限内支付价款", .option⟩
theorem rule_1c8035c2d78a_51 (e : Evidence) :
    applyRule check_1c8035c2d78a_51 e = result check_1c8035c2d78a_51.mode ↔
      e.sameMatter = true ∧ e.applicable = .yes ∧ e.conditionFacts check_1c8035c2d78a_51.condition = .yes ∧
      e.exceptionApplies = .no ∧ e.responseScope check_1c8035c2d78a_51.response = .yes :=
  triggered_iff check_1c8035c2d78a_51 e
example : tests check_1c8035c2d78a_51 =
    [.possible, .outside, .outside, .pending, .notTriggered, .pending,
     .exception, .pending, .outside, .pending, .notTriggered] := by rfl

end LocalLaw.Supplement
