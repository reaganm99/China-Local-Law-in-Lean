import LocalLaw.ConditionalRoutes

/- 仅判断完整条件成立时是否进入相应后件。前件内的否定、并列、择一、期限和交叉引用须整体核实。
适用主体、例外及后件的程序前提均另核。后件全文作为本分支的定位依据，仍须逐项核对其中的要求。
未触发不能反推出相反的实体结论。本模型不判断其他依据的效力。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.ConditionalRoutes

/- 《银川市古树名木保护管理条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127e2c0fa21b7
原文节选
第十九条（节选）　违反本条例规定，擅自处理未经死亡确认的古树名木，由市古树名木管理部门按每株二万元处以罚款。
事项与原文指定办理方
-/
def check_43ae04c9d50b_19 : Rule :=
  ⟨"违反本条例规定，擅自处理未经死亡确认的古树名木，", "由市古树名木管理部门按每株二万元处以罚款", .assignment⟩
theorem rule_43ae04c9d50b_19 (e : Evidence) :
    applyRule check_43ae04c9d50b_19 e = result check_43ae04c9d50b_19.mode ↔
      e.sameMatter = true ∧ e.applicable = .yes ∧ e.conditionFacts check_43ae04c9d50b_19.condition = .yes ∧
      e.exceptionApplies = .no ∧ e.responseScope check_43ae04c9d50b_19.response = .yes :=
  triggered_iff check_43ae04c9d50b_19 e
example : tests check_43ae04c9d50b_19 =
    [.assigned, .outside, .outside, .pending, .notTriggered, .pending,
     .exception, .pending, .outside, .pending, .notTriggered] := by rfl

/- 《银川市城市房地产开发经营管理条例》
https://flk.npc.gov.cn/detail?id=ff808181927f09310194072170bc25be
原文节选
第三十二条（节选）　房地产开发项目转让和商品房销售价格，由当事人协商议定；
事项与原文指定办理方
-/
def check_1b968d79ad37_32 : Rule :=
  ⟨"房地产开发项目转让和商品房销售价格，", "由当事人协商议定", .assignment⟩
theorem rule_1b968d79ad37_32 (e : Evidence) :
    applyRule check_1b968d79ad37_32 e = result check_1b968d79ad37_32.mode ↔
      e.sameMatter = true ∧ e.applicable = .yes ∧ e.conditionFacts check_1b968d79ad37_32.condition = .yes ∧
      e.exceptionApplies = .no ∧ e.responseScope check_1b968d79ad37_32.response = .yes :=
  triggered_iff check_1b968d79ad37_32 e
example : tests check_1b968d79ad37_32 =
    [.assigned, .outside, .outside, .pending, .notTriggered, .pending,
     .exception, .pending, .outside, .pending, .notTriggered] := by rfl

end LocalLaw.Supplement
