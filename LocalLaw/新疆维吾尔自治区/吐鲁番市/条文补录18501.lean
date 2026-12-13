import LocalLaw.ConditionalRoutes

/- 仅判断完整条件成立时是否进入相应后件。前件内的否定、并列、择一、期限和交叉引用须整体核实。
适用主体、例外及后件的程序前提均另核。后件全文作为本分支的定位依据，仍须逐项核对其中的要求。
未触发不能反推出相反的实体结论。本模型不判断其他依据的效力。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.ConditionalRoutes

/- 《吐鲁番市人民代表大会议事规则》
https://flk.npc.gov.cn/detail?id=ff80818189b5c5ae0189bacd0867119d
原文节选
第三十七条（节选）　市国民经济和社会发展计划、市预算经市人民代表大会批准后，在执行过程中必须作部分调整的，市人民政府应当将调整方案提请市人民代表大会常务委员会审查和批准。
按条内指引核对完整前件与应办分支
-/
def check_e0cec71978f7_37 : Rule :=
  ⟨"市国民经济和社会发展计划、市预算经市人民代表大会批准后，在执行过程中必须作部分调整的", "市人民政府应当将调整方案提请市人民代表大会常务委员会审查和批准", .duty⟩
theorem rule_e0cec71978f7_37 (e : Evidence) :
    applyRule check_e0cec71978f7_37 e = result check_e0cec71978f7_37.mode ↔
      e.sameMatter = true ∧ e.applicable = .yes ∧ e.conditionFacts check_e0cec71978f7_37.condition = .yes ∧
      e.exceptionApplies = .no ∧ e.responseScope check_e0cec71978f7_37.response = .yes :=
  triggered_iff check_e0cec71978f7_37 e
example : tests check_e0cec71978f7_37 =
    [.required, .outside, .outside, .pending, .notTriggered, .pending,
     .exception, .pending, .outside, .pending, .notTriggered] := by rfl

/- 《吐鲁番市地下水资源保护条例》
https://flk.npc.gov.cn/detail?id=ff8081818c0fb653018c13f478c40e50
原文节选
第十三条（节选）　地下水取用水户应当按照批准的年度计划用水量取水，确需调整年计划用水量的，应当向原批准机关提出用水计划调整建议，并提交年计划用水量增减原因的说明和相关证明材料。
按条内指引核对完整前件与应办分支
-/
def check_ae5f29ab3957_13 : Rule :=
  ⟨"地下水取用水户应当按照批准的年度计划用水量取水，确需调整年计划用水量的", "应当向原批准机关提出用水计划调整建议，并提交年计划用水量增减原因的说明和相关证明材料", .duty⟩
theorem rule_ae5f29ab3957_13 (e : Evidence) :
    applyRule check_ae5f29ab3957_13 e = result check_ae5f29ab3957_13.mode ↔
      e.sameMatter = true ∧ e.applicable = .yes ∧ e.conditionFacts check_ae5f29ab3957_13.condition = .yes ∧
      e.exceptionApplies = .no ∧ e.responseScope check_ae5f29ab3957_13.response = .yes :=
  triggered_iff check_ae5f29ab3957_13 e
example : tests check_ae5f29ab3957_13 =
    [.required, .outside, .outside, .pending, .notTriggered, .pending,
     .exception, .pending, .outside, .pending, .notTriggered] := by rfl

end LocalLaw.Supplement
