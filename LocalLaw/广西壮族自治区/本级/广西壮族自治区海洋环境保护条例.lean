import Std

/- 《广西壮族自治区海洋环境保护条例》
广西壮族自治区人民代表大会常务委员会 · 索引公布日 2018-09-30，施行日 2018-09-30
https://flk.npc.gov.cn/detail?id=ff8080816ea719d7016eb13c187e5ea6
-/

namespace LocalLaw.«广西壮族自治区».«本级».«广西壮族自治区海洋环境保护条例»

/- 原文
第三十一条　海岸工程、海洋工程建设项目的环境保护设施，应当与主体工程同时设计、同时施工、同时投产使用，并符合经批准的环境影响评价报告书（表）的要求。
海洋工程的建设单位应当依法在该工程投入运行之日起三十个工作日前向原审批该工程环境影响报告书（表）的行政主管部门申请环境保护设施验收，未经验收或者验收不合格的，建设项目不得投入生产或者使用。
-/

/- 海洋工程环保设施验收。投入运行前三十个工作日前向原审批部门申请，投入生产或者使用须通过验收。 -/
def marineFacilityChecks (workdaysAhead : Nat) (appliedToOriginalAuthority passedInspection : Bool) : Bool :=
  decide (30 ≤ workdaysAhead) && appliedToOriginalAuthority && passedInspection

theorem late_application_fails (d : Nat) (original passed : Bool) (h : d < 30) :
    marineFacilityChecks d original passed = false := by
  simp [marineFacilityChecks, Nat.not_le_of_gt h]

example : marineFacilityChecks 30 true true = true := by decide
example : marineFacilityChecks 45 true false = false := by decide
example : marineFacilityChecks 45 false true = false := by decide

/- 原文
第三十八条　海岸工程、海洋工程的环境影响评价文件经批准后，工程的性质、规模、地点、生产工艺或者拟采取的环境保护措施等发生重大改变的，建设单位应当重新报请批准该工程的环境影响评价文件。
海岸工程、海洋工程的环境影响评价文件自批准之日起超过五年方开工建设的，其环境影响评价文件应当在该工程开工建设前报原审批部门重新审核。
-/

/- 环评文件获批后的复核程序。重大改变须重新报批；批准逾五年方开工的，须在开工前报原审批部门重新审核。 -/
def eiaFollowup (majorChange overFiveYearsAtStart : Bool) (reapplied reviewedBeforeStart : Bool) : Bool :=
  (!majorChange || reapplied) && (!overFiveYearsAtStart || reviewedBeforeStart)

theorem both_eia_procedures_trigger (reapplied reviewed : Bool) :
    eiaFollowup true true reapplied reviewed = (reapplied && reviewed) := by
  rfl

example : eiaFollowup true false true false = true := by decide
example : eiaFollowup true true true false = false := by decide
example : eiaFollowup false true false true = true := by decide

end LocalLaw.«广西壮族自治区».«本级».«广西壮族自治区海洋环境保护条例»
