import Std

/- 《辽宁省实施《中华人民共和国全国人民代表大会和地方各级人民代表大会代表法》办法》
辽宁省人民代表大会常务委员会 · 索引公布日 2026-07-29，施行日 2026-07-29
https://flk.npc.gov.cn/detail?id=ff8081819ff54ab801a094799925093f
-/

namespace LocalLaw.«辽宁省».«本级».«辽宁省实施《中华人民共和国全国人民代表大会和地方各级人民代表大会代表法》办法»

/- 原文
第二十九条　地方各级人民代表大会闭会期间代表的活动经费，每年由县级以上的地方各级人民代表大会常务委员会的办事机构或者乡、民族乡、镇的人民代表大会主席团根据代表活动的实际需要制定计划，由本级人民政府列入年度财政预算，由财政部门专项拨付。
地方各级人民代表大会代表活动经费专款专用，由本级人民代表大会常务委员会的工作机构或者乡、民族乡、镇的人民代表大会主席团管理。
-/

/- 闭会期间代表活动经费的预算和拨付。闭会期间代表活动经费列入本级政府年度预算且由财政部门专项拨付 -/
def sessionRecessFundingSatisfied
    (fundsForDeputyActivitiesDuringRecess inSameLevelAnnualBudget specialFinanceAllocation : Bool) :
    Bool :=
  fundsForDeputyActivitiesDuringRecess && inSameLevelAnnualBudget && specialFinanceAllocation

theorem budget_alone_does_not_satisfy_funding :
    sessionRecessFundingSatisfied true true false = false := by decide

example : sessionRecessFundingSatisfied true true true = true := by decide
example : sessionRecessFundingSatisfied true false true = false := by decide

/- 原文
第三十三条　代表被依法暂时停止执行代表职务，或者在代表任期内恢复其执行代表职务，由本级人民代表大会常务委员会或者乡、民族乡、镇的人民代表大会主席团通知代表本人、代表原选举单位或者原选区。
-/

/- 代表职务暂时停止或恢复的通知。依法暂时停止执行代表职务或在任期内恢复执行时，通知代表本人以及原选举单位或原选区 -/
def representativeNoticeRequired
    (lawfullySuspended restored duringTerm : Bool) : Bool :=
  lawfullySuspended || (restored && duringTerm)

theorem late_restoration_requires_separate_suspension (lawfullySuspended : Bool) :
    representativeNoticeRequired lawfullySuspended true false = lawfullySuspended := by
  cases lawfullySuspended <;> decide

example : representativeNoticeRequired false true true = true := by decide
example : representativeNoticeRequired false true false = false := by decide

end LocalLaw.«辽宁省».«本级».«辽宁省实施《中华人民共和国全国人民代表大会和地方各级人民代表大会代表法》办法»
