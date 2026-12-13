import LocalLaw.ConditionalRoutes

/- 仅判断完整条件成立时是否进入相应后件。前件内的否定、并列、择一、期限和交叉引用须整体核实。
适用主体、例外及后件的程序前提均另核。后件全文作为本分支的定位依据，仍须逐项核对其中的要求。
未触发不能反推出相反的实体结论。本模型不判断其他依据的效力。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.ConditionalRoutes

/- 《揭阳古城保护条例》
https://flk.npc.gov.cn/detail?id=2c90e5ba6a291d8f016bdb3ab0572fae
原文节选
第五十一条（节选）　本章规定的行政处罚以及与行政处罚相关的行政强制措施，在实施综合执法的领域，由人民政府城市管理和综合执法部门集中行使。
事项与原文指定办理方
-/
def check_be9b879c95b4_51 : Rule :=
  ⟨"本章规定的行政处罚以及与行政处罚相关的行政强制措施，在实施综合执法的领域，", "由人民政府城市管理和综合执法部门集中行使", .assignment⟩
theorem rule_be9b879c95b4_51 (e : Evidence) :
    applyRule check_be9b879c95b4_51 e = result check_be9b879c95b4_51.mode ↔
      e.sameMatter = true ∧ e.applicable = .yes ∧ e.conditionFacts check_be9b879c95b4_51.condition = .yes ∧
      e.exceptionApplies = .no ∧ e.responseScope check_be9b879c95b4_51.response = .yes :=
  triggered_iff check_be9b879c95b4_51 e
example : tests check_be9b879c95b4_51 =
    [.assigned, .outside, .outside, .pending, .notTriggered, .pending,
     .exception, .pending, .outside, .pending, .notTriggered] := by rfl

/- 《揭阳市烟花爆竹燃放安全管理条例》
https://flk.npc.gov.cn/detail?id=ff80808177e75f880178fdbb2d735312
原文节选
第七条（节选）　前款所涉城市建成区的具体范围由所在地县级人民政府划定并公布。
事项与原文指定办理方
-/
def check_8d1266d5c659_7 : Rule :=
  ⟨"前款所涉城市建成区的具体范围", "由所在地县级人民政府划定并公布", .assignment⟩
theorem rule_8d1266d5c659_7 (e : Evidence) :
    applyRule check_8d1266d5c659_7 e = result check_8d1266d5c659_7.mode ↔
      e.sameMatter = true ∧ e.applicable = .yes ∧ e.conditionFacts check_8d1266d5c659_7.condition = .yes ∧
      e.exceptionApplies = .no ∧ e.responseScope check_8d1266d5c659_7.response = .yes :=
  triggered_iff check_8d1266d5c659_7 e
example : tests check_8d1266d5c659_7 =
    [.assigned, .outside, .outside, .pending, .notTriggered, .pending,
     .exception, .pending, .outside, .pending, .notTriggered] := by rfl

/- 《揭阳市重点流域水环境保护条例》
https://flk.npc.gov.cn/detail?id=2c90e5bb692e8155016931e24d3c0a91
原文节选
第五十一条（节选）　本条例规定的行政处罚以及与行政处罚相关的行政强制措施，在实施综合执法的领域，由县级以上人民政府城市管理和综合执法部门集中行使。
事项与原文指定办理方
-/
def check_ff3fc6fe5f77_51 : Rule :=
  ⟨"本条例规定的行政处罚以及与行政处罚相关的行政强制措施，在实施综合执法的领域，", "由县级以上人民政府城市管理和综合执法部门集中行使", .assignment⟩
theorem rule_ff3fc6fe5f77_51 (e : Evidence) :
    applyRule check_ff3fc6fe5f77_51 e = result check_ff3fc6fe5f77_51.mode ↔
      e.sameMatter = true ∧ e.applicable = .yes ∧ e.conditionFacts check_ff3fc6fe5f77_51.condition = .yes ∧
      e.exceptionApplies = .no ∧ e.responseScope check_ff3fc6fe5f77_51.response = .yes :=
  triggered_iff check_ff3fc6fe5f77_51 e
example : tests check_ff3fc6fe5f77_51 =
    [.assigned, .outside, .outside, .pending, .notTriggered, .pending,
     .exception, .pending, .outside, .pending, .notTriggered] := by rfl

end LocalLaw.Supplement
