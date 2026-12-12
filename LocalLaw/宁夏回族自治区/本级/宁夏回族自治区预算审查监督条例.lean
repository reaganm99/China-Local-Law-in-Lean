import Std

/- 《宁夏回族自治区预算审查监督条例》
宁夏回族自治区人民代表大会常务委员会 · 索引公布日 2018-11-29，施行日 2019-01-01
https://flk.npc.gov.cn/detail?id=2c90e5bb65c68cfd016795aabe611cb2
-/

namespace LocalLaw.«宁夏回族自治区».«本级».«宁夏回族自治区预算审查监督条例»

/- 原文
第十八条　县级以上各级人民代表大会财政经济委员会、常务委员会有关工作机构对本级预算草案初步方案提出的初步审查意见或者研究意见，交本级人民政府财政部门研究处理。财政部门应当在收到初步审查意见或者研究意见后十日内，将研究处理情况以书面报告形式予以反馈。
县级以上各级人民代表大会常务委员会应当将初步审查意见或者研究意见和本级人民政府、财政部门反馈的处理情况报告，印发本级人大代表。
-/

/- 第一款，财政部门收到初步审查意见或研究意见后的反馈。收到意见后十日内书面反馈研究处理情况。 -/
def draftBudgetResponse (daysAfterReceipt : Nat) (writtenReport : Bool) : Prop :=
  daysAfterReceipt ≤ 10 ∧ writtenReport = true

theorem draftBudgetResponseRequiresWrittenTimelyReport (daysAfterReceipt : Nat) :
    draftBudgetResponse daysAfterReceipt true ↔ daysAfterReceipt ≤ 10 := by
  simp [draftBudgetResponse]

example : draftBudgetResponse 10 true := by unfold draftBudgetResponse; decide
example : ¬ draftBudgetResponse 11 true := by unfold draftBudgetResponse; decide
example : ¬ draftBudgetResponse 5 false := by unfold draftBudgetResponse; decide

/- 原文
第二十六条　经县级以上各级人民代表大会批准的预算，在执行中出现下列情况之一的，应当进行预算调整：
（一）需要增加或者减少预算总支出的；
（二）需要调入预算稳定调节基金的；
（三）需要调减预算安排的重点支出数额的；
（四）需要增加举借债务数额的。
-/

/- 已由县级以上人大批准且处于执行中的预算。总支出增减、调入预算稳定调节基金、重点支出调减、举借债务增加的需要均触发预算调整。 -/
def budgetAdjustmentRequired
    (changeTotal transferStabilizationFund reducePriority increaseBorrowing : Bool) : Bool :=
  changeTotal || transferStabilizationFund || reducePriority || increaseBorrowing

theorem increasedBorrowingRequiresBudgetAdjustment
    (changeTotal transferStabilizationFund reducePriority : Bool) :
    budgetAdjustmentRequired changeTotal transferStabilizationFund reducePriority true = true := by
  simp [budgetAdjustmentRequired]

example : budgetAdjustmentRequired false true false false = true := by decide
example : budgetAdjustmentRequired false false false false = false := by decide

end LocalLaw.«宁夏回族自治区».«本级».«宁夏回族自治区预算审查监督条例»
