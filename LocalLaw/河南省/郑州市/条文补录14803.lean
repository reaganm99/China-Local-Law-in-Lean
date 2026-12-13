import LocalLaw.ConditionalRoutes

/- 仅判断完整条件成立时是否进入相应后件。前件内的否定、并列、择一、期限和交叉引用须整体核实。
适用主体、例外及后件的程序前提均另核。后件全文作为本分支的定位依据，仍须逐项核对其中的要求。
未触发不能反推出相反的实体结论。本模型不判断其他依据的效力。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.ConditionalRoutes

/- 《郑州市政府投资项目管理条例》
https://flk.npc.gov.cn/detail?id=2c90e5ba688825240168ad53fe490abc
原文节选
第十七条（节选）　政府投资项目计划执行过程中，确需调整年度政府总投资的，由市投资主管部门征求市财政等有关部门意见后制定调整方案，报市人民政府批准。
完整前件与指定办理分支
-/
def check_e6eb2030c465_17 : Rule :=
  ⟨"政府投资项目计划执行过程中，确需调整年度政府总投资的", "由市投资主管部门征求市财政等有关部门意见后制定调整方案，报市人民政府批准", .assignment⟩
theorem rule_e6eb2030c465_17 (e : Evidence) :
    applyRule check_e6eb2030c465_17 e = result check_e6eb2030c465_17.mode ↔
      e.sameMatter = true ∧ e.applicable = .yes ∧ e.conditionFacts check_e6eb2030c465_17.condition = .yes ∧
      e.exceptionApplies = .no ∧ e.responseScope check_e6eb2030c465_17.response = .yes :=
  triggered_iff check_e6eb2030c465_17 e
example : tests check_e6eb2030c465_17 =
    [.assigned, .outside, .outside, .pending, .notTriggered, .pending,
     .exception, .pending, .outside, .pending, .notTriggered] := by rfl

/- 《郑州市政府投资项目管理条例》
https://flk.npc.gov.cn/detail?id=2c90e5ba688825240168ad53fe490abc
原文节选
第十八条（节选）　根据项目建设的实际需要，需对已批准项目的年度投资进行调整的，由市投资主管部门征求市财政等有关部门意见后制定调整方案，报市人民政府批准。
完整前件与指定办理分支
-/
def check_e6eb2030c465_18 : Rule :=
  ⟨"根据项目建设的实际需要，需对已批准项目的年度投资进行调整的", "由市投资主管部门征求市财政等有关部门意见后制定调整方案，报市人民政府批准", .assignment⟩
theorem rule_e6eb2030c465_18 (e : Evidence) :
    applyRule check_e6eb2030c465_18 e = result check_e6eb2030c465_18.mode ↔
      e.sameMatter = true ∧ e.applicable = .yes ∧ e.conditionFacts check_e6eb2030c465_18.condition = .yes ∧
      e.exceptionApplies = .no ∧ e.responseScope check_e6eb2030c465_18.response = .yes :=
  triggered_iff check_e6eb2030c465_18 e
example : tests check_e6eb2030c465_18 =
    [.assigned, .outside, .outside, .pending, .notTriggered, .pending,
     .exception, .pending, .outside, .pending, .notTriggered] := by rfl

/- 《郑州市物业管理条例》
https://flk.npc.gov.cn/detail?id=ff8081817bf35874017c179318343d1d
原文节选
第二十条（节选）　备案事项发生变更的，业主委员会应当自变更之日起三十日内，向原备案机关备案。
完整前件与应办分支
-/
def check_b41c2e8766ba_20 : Rule :=
  ⟨"备案事项发生变更的", "业主委员会应当自变更之日起三十日内，向原备案机关备案", .duty⟩
theorem rule_b41c2e8766ba_20 (e : Evidence) :
    applyRule check_b41c2e8766ba_20 e = result check_b41c2e8766ba_20.mode ↔
      e.sameMatter = true ∧ e.applicable = .yes ∧ e.conditionFacts check_b41c2e8766ba_20.condition = .yes ∧
      e.exceptionApplies = .no ∧ e.responseScope check_b41c2e8766ba_20.response = .yes :=
  triggered_iff check_b41c2e8766ba_20 e
example : tests check_b41c2e8766ba_20 =
    [.required, .outside, .outside, .pending, .notTriggered, .pending,
     .exception, .pending, .outside, .pending, .notTriggered] := by rfl

/- 《郑州市物业管理条例》
https://flk.npc.gov.cn/detail?id=ff8081817bf35874017c179318343d1d
原文节选
第五十四条（节选）　依照规定需经有关部门批准的，应当依法办理批准手续。
完整前件与应办分支
-/
def check_b41c2e8766ba_54 : Rule :=
  ⟨"依照规定需经有关部门批准的", "应当依法办理批准手续", .duty⟩
theorem rule_b41c2e8766ba_54 (e : Evidence) :
    applyRule check_b41c2e8766ba_54 e = result check_b41c2e8766ba_54.mode ↔
      e.sameMatter = true ∧ e.applicable = .yes ∧ e.conditionFacts check_b41c2e8766ba_54.condition = .yes ∧
      e.exceptionApplies = .no ∧ e.responseScope check_b41c2e8766ba_54.response = .yes :=
  triggered_iff check_b41c2e8766ba_54 e
example : tests check_b41c2e8766ba_54 =
    [.required, .outside, .outside, .pending, .notTriggered, .pending,
     .exception, .pending, .outside, .pending, .notTriggered] := by rfl

end LocalLaw.Supplement
