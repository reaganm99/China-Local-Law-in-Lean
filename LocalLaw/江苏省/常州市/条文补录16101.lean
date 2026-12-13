import LocalLaw.ConditionalRoutes

/- 仅判断完整条件成立时是否进入相应后件。前件内的否定、并列、择一、期限和交叉引用须整体核实。
适用主体、例外及后件的程序前提均另核。后件全文作为本分支的定位依据，仍须逐项核对其中的要求。
未触发不能反推出相反的实体结论。本模型不判断其他依据的效力。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.ConditionalRoutes

/- 《常州市住宅物业管理条例》
https://flk.npc.gov.cn/detail?id=ff8081819150444501919d684e3f325f
原文节选
第八十五条（节选）　其他管理人接受委托，为业主提供建筑物及其附属设施的维修养护、环境卫生和相关秩序的管理维护等物业服务的，适用本条例有关物业服务企业的规定。
分句明示条件·完整前件与适用依据分支
-/
def check_b8e68550ffb2_85 : Rule :=
  ⟨"其他管理人接受委托，为业主提供建筑物及其附属设施的维修养护、环境卫生和相关秩序的管理维护等物业服务的", "适用本条例有关物业服务企业的规定", .referral⟩
theorem rule_b8e68550ffb2_85 (e : Evidence) :
    applyRule check_b8e68550ffb2_85 e = result check_b8e68550ffb2_85.mode ↔
      e.sameMatter = true ∧ e.applicable = .yes ∧ e.conditionFacts check_b8e68550ffb2_85.condition = .yes ∧
      e.exceptionApplies = .no ∧ e.responseScope check_b8e68550ffb2_85.response = .yes :=
  triggered_iff check_b8e68550ffb2_85 e
example : tests check_b8e68550ffb2_85 =
    [.referred, .outside, .outside, .pending, .notTriggered, .pending,
     .exception, .pending, .outside, .pending, .notTriggered] := by rfl

/- 《常州市天目湖保护条例》
https://flk.npc.gov.cn/detail?id=ff8081817ca25a70017ca6b501eb0f6b
原文节选
第四十六条（节选）　本条例规定的行政处罚，按照相对集中行政处罚权的有关规定由其他执法主体行使的，依照其规定执行。
分句明示条件·完整前件与适用依据分支
-/
def check_766cd8f4d8c7_46 : Rule :=
  ⟨"本条例规定的行政处罚，按照相对集中行政处罚权的有关规定由其他执法主体行使的", "依照其规定执行", .referral⟩
theorem rule_766cd8f4d8c7_46 (e : Evidence) :
    applyRule check_766cd8f4d8c7_46 e = result check_766cd8f4d8c7_46.mode ↔
      e.sameMatter = true ∧ e.applicable = .yes ∧ e.conditionFacts check_766cd8f4d8c7_46.condition = .yes ∧
      e.exceptionApplies = .no ∧ e.responseScope check_766cd8f4d8c7_46.response = .yes :=
  triggered_iff check_766cd8f4d8c7_46 e
example : tests check_766cd8f4d8c7_46 =
    [.referred, .outside, .outside, .pending, .notTriggered, .pending,
     .exception, .pending, .outside, .pending, .notTriggered] := by rfl

end LocalLaw.Supplement
