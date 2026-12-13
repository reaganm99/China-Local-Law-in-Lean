import Std

/- 《山西省实施《中华人民共和国教师法》办法》
山西省人民代表大会常务委员会 · 索引公布日 1996-08-01
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127f5889c35bf
-/

namespace LocalLaw.«山西省».«本级».«山西省实施《中华人民共和国教师法》办法»

/- 原文
第十三条　教育行政部门、学校主管部门应制定本地区、本部门教师的进修培训规划和实施方案;学校及其他教育机构应有计划地安排教师参加进修培训，对教师至少每三年培训一次;教师应接受规定的进修培训任务。
技工学校教师的进修培训规划和方案，由劳动行政部门制定和实施。
-/

/- 教师进修培训。学校及其他教育机构至少每三年安排一次教师培训 -/
def meetsTrainingFrequency (intervalYears : Nat) : Prop :=
  intervalYears ≤ 3

theorem intervalAboveThreeYearsFails (intervalYears : Nat) (h : 3 < intervalYears) :
    ¬ meetsTrainingFrequency intervalYears := by
  exact Nat.not_le_of_gt h

example : meetsTrainingFrequency 3 := by unfold meetsTrainingFrequency; decide
example : ¬ meetsTrainingFrequency 4 := by unfold meetsTrainingFrequency; decide

/- 原文
第十六条　教师的平均工资水平应当不低于或高于国家公务员的平均工资水平。国家补助、集体支付工资的教师的工资不得低于当地职工工资最低限额标准，逐步做到与当地国家支付工资的教师同工同酬。
-/

/- 教师工资下限。国家补助且由集体支付工资的教师适用当地职工工资最低限额 -/
def satisfiesLocalWageFloor (stateSubsidized collectivePay : Bool)
    (wage localMinimum : Nat) : Prop :=
  stateSubsidized = true → collectivePay = true → localMinimum ≤ wage

theorem coveredWageBelowMinimumFails (wage localMinimum : Nat) (h : wage < localMinimum) :
    ¬ satisfiesLocalWageFloor true true wage localMinimum := by
  intro complies
  exact Nat.not_le_of_gt h (complies rfl rfl)

example : satisfiesLocalWageFloor true true 100 100 := by
  intro _ _
  decide

example : ¬ satisfiesLocalWageFloor true true 99 100 := by
  exact coveredWageBelowMinimumFails 99 100 (by decide)

end LocalLaw.«山西省».«本级».«山西省实施《中华人民共和国教师法》办法»
