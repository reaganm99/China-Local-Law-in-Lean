import LocalLaw.ConditionalRoutes

/- 仅判断完整条件成立时是否进入相应后件。前件内的否定、并列、择一、期限和交叉引用须整体核实。
适用主体、例外及后件的程序前提均另核。后件全文作为本分支的定位依据，仍须逐项核对其中的要求。
未触发不能反推出相反的实体结论。本模型不判断其他依据的效力。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.ConditionalRoutes

/- 《南充市物业管理条例》
https://flk.npc.gov.cn/detail?id=ff8081819014efb40190433c310b3003
原文节选
第三条（节选）　《中华人民共和国民法典》、《物业管理条例》、《四川省物业管理条例》对业主的权利和义务、业主大会的设立和召开、业主共同决定事项、业主委员会的选举产生和履职、物业服务人的服务、物业的使用与维护、物业活动的监督管理等有规定的，从其规定。
完整前件与适用依据分支
-/
def check_9f4dbcbcf9e2_3 : Rule :=
  ⟨"《中华人民共和国民法典》、《物业管理条例》、《四川省物业管理条例》对业主的权利和义务、业主大会的设立和召开、业主共同决定事项、业主委员会的选举产生和履职、物业服务人的服务、物业的使用与维护、物业活动的监督管理等有规定的", "从其规定", .referral⟩
theorem rule_9f4dbcbcf9e2_3 (e : Evidence) :
    applyRule check_9f4dbcbcf9e2_3 e = result check_9f4dbcbcf9e2_3.mode ↔
      e.sameMatter = true ∧ e.applicable = .yes ∧ e.conditionFacts check_9f4dbcbcf9e2_3.condition = .yes ∧
      e.exceptionApplies = .no ∧ e.responseScope check_9f4dbcbcf9e2_3.response = .yes :=
  triggered_iff check_9f4dbcbcf9e2_3 e
example : tests check_9f4dbcbcf9e2_3 =
    [.referred, .outside, .outside, .pending, .notTriggered, .pending,
     .exception, .pending, .outside, .pending, .notTriggered] := by rfl

/- 《南充市生活垃圾管理条例》
https://flk.npc.gov.cn/detail?id=ff808181927f12760194061ee1872f9a
原文节选
第三条（节选）　国家生活垃圾分类管理标准调整的，从其规定。
完整前件与适用依据分支
-/
def check_5c8363c90964_3 : Rule :=
  ⟨"国家生活垃圾分类管理标准调整的", "从其规定", .referral⟩
theorem rule_5c8363c90964_3 (e : Evidence) :
    applyRule check_5c8363c90964_3 e = result check_5c8363c90964_3.mode ↔
      e.sameMatter = true ∧ e.applicable = .yes ∧ e.conditionFacts check_5c8363c90964_3.condition = .yes ∧
      e.exceptionApplies = .no ∧ e.responseScope check_5c8363c90964_3.response = .yes :=
  triggered_iff check_5c8363c90964_3 e
example : tests check_5c8363c90964_3 =
    [.referred, .outside, .outside, .pending, .notTriggered, .pending,
     .exception, .pending, .outside, .pending, .notTriggered] := by rfl

end LocalLaw.Supplement
