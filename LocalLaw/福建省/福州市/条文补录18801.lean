import LocalLaw.ConditionalRoutes

/- 仅判断完整条件成立时是否进入相应后件。前件内的否定、并列、择一、期限和交叉引用须整体核实。
适用主体、例外及后件的程序前提均另核。后件全文作为本分支的定位依据，仍须逐项核对其中的要求。
未触发不能反推出相反的实体结论。本模型不判断其他依据的效力。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.ConditionalRoutes

/- 《福州市园林绿化管理条例》
https://flk.npc.gov.cn/detail?id=ff808181a1440cda01a1800519000f95
原文节选
第四十一条（节选）　本条例涉及的绿化补偿费、绿化赔偿费的具体标准和缴纳办法，由市、县（市）人民政府制定。
事项与原文指定办理方
-/
def check_29311054c9b5_41 : Rule :=
  ⟨"本条例涉及的绿化补偿费、绿化赔偿费的具体标准和缴纳办法，", "由市、县（市）人民政府制定", .assignment⟩
theorem rule_29311054c9b5_41 (e : Evidence) :
    applyRule check_29311054c9b5_41 e = result check_29311054c9b5_41.mode ↔
      e.sameMatter = true ∧ e.applicable = .yes ∧ e.conditionFacts check_29311054c9b5_41.condition = .yes ∧
      e.exceptionApplies = .no ∧ e.responseScope check_29311054c9b5_41.response = .yes :=
  triggered_iff check_29311054c9b5_41 e
example : tests check_29311054c9b5_41 =
    [.assigned, .outside, .outside, .pending, .notTriggered, .pending,
     .exception, .pending, .outside, .pending, .notTriggered] := by rfl

/- 《福州市城市供水管理办法》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016128004f9b419c
原文节选
第二十九条（节选）　供水企业的服务水压符合国家标准不需要设置二次供水设施的建筑，最终用户计量水表以外的供水管道及附属设施（含水表），由供水企业负责管理和维护；
事项与原文指定办理方
-/
def check_d57f67a8d2c5_29 : Rule :=
  ⟨"供水企业的服务水压符合国家标准不需要设置二次供水设施的建筑，最终用户计量水表以外的供水管道及附属设施（含水表），", "由供水企业负责管理和维护", .assignment⟩
theorem rule_d57f67a8d2c5_29 (e : Evidence) :
    applyRule check_d57f67a8d2c5_29 e = result check_d57f67a8d2c5_29.mode ↔
      e.sameMatter = true ∧ e.applicable = .yes ∧ e.conditionFacts check_d57f67a8d2c5_29.condition = .yes ∧
      e.exceptionApplies = .no ∧ e.responseScope check_d57f67a8d2c5_29.response = .yes :=
  triggered_iff check_d57f67a8d2c5_29 e
example : tests check_d57f67a8d2c5_29 =
    [.assigned, .outside, .outside, .pending, .notTriggered, .pending,
     .exception, .pending, .outside, .pending, .notTriggered] := by rfl

/- 《福州市私营企业工会若干规定》
https://flk.npc.gov.cn/detail?id=4028abcc6127779301612802378e43ce
原文节选
第十九条（节选）　私营企业专职工会主席、副主席任职期间的工资和福利待遇经上一级工会与企业协商确定后，由企业支付；
事项与原文指定办理方
-/
def check_5fb2c26f7de6_19 : Rule :=
  ⟨"私营企业专职工会主席、副主席任职期间的工资和福利待遇经上一级工会与企业协商确定后，", "由企业支付", .assignment⟩
theorem rule_5fb2c26f7de6_19 (e : Evidence) :
    applyRule check_5fb2c26f7de6_19 e = result check_5fb2c26f7de6_19.mode ↔
      e.sameMatter = true ∧ e.applicable = .yes ∧ e.conditionFacts check_5fb2c26f7de6_19.condition = .yes ∧
      e.exceptionApplies = .no ∧ e.responseScope check_5fb2c26f7de6_19.response = .yes :=
  triggered_iff check_5fb2c26f7de6_19 e
example : tests check_5fb2c26f7de6_19 =
    [.assigned, .outside, .outside, .pending, .notTriggered, .pending,
     .exception, .pending, .outside, .pending, .notTriggered] := by rfl

end LocalLaw.Supplement
