import Std

/- 《上海市社会救助条例》
上海市人民代表大会常务委员会 · 索引公布日 2024-12-31，施行日 2025-01-01
https://flk.npc.gov.cn/detail?id=ff808181927f0e7b01955fc0738f62e9
-/

namespace LocalLaw.«上海市».«上海市社会救助条例»

/- 原文
第十二条　刚性支出困难家庭，是指具有下列情形之一，且在本市共同生活的家庭成员年人均可支配收入低于本市上年度全市居民人均可支配收入、家庭财产符合本市最低生活保障边缘家庭申请专项救助财产标准规定的本市户籍家庭：
（一）家庭可支配收入扣除医疗、教育费用等必需支出后，在本市共同生活的家庭成员月人均可支配收入低于本市最低生活保障标准的；
（二）家庭年医疗费用支出在家庭年可支配收入中的占比达到或者超过规定比例的。
-/

/- 刚性支出困难家庭的认定条件。本市户籍家庭须同时满足年人均收入严格低于参照值、财产符合标准，并具备扣除必需支出后月人均收入低于低保标准或年医疗支出占比达到规定比例两种情形之一。 -/
def rigidExpenseHardship (localRegistration assetsMeet medicalRatioMeets : Bool)
    (annualPerPerson annualReference : Nat) (netMonthlyPerPerson minimumLiving : Int) : Bool :=
  localRegistration && assetsMeet && decide (annualPerPerson < annualReference) &&
    (decide (netMonthlyPerPerson < minimumLiving) || medicalRatioMeets)

theorem annualIncomeAtThresholdDoesNotQualify (annualReference : Nat)
    (netMonthlyPerPerson minimumLiving : Int) :
    rigidExpenseHardship true true true annualReference annualReference
      netMonthlyPerPerson minimumLiving = false := by
  simp [rigidExpenseHardship]

example : rigidExpenseHardship true true false 19 20 4 5 = true := by decide
example : rigidExpenseHardship true true true 19 20 5 5 = true := by decide
example : rigidExpenseHardship true true false 19 20 5 5 = false := by decide

end LocalLaw.«上海市».«上海市社会救助条例»


/- 《上海市社会救助条例》
上海市人民代表大会常务委员会 · 索引公布日 2024-12-31，施行日 2025-01-01
https://flk.npc.gov.cn/detail?id=ff808181927f0e7b01955fc0738f62e9
-/

namespace LocalLaw.«上海市».«本级».«上海市社会救助条例».Extra9

/- 原文
第九条　本市对最低生活保障家庭、最低生活保障边缘家庭、刚性支出困难家庭、特困人员、自然灾害受灾人员和临时救助对象，根据其家庭经济状况或者实际困难，分类给予相应的社会救助。
-/

/- 全文。对列举对象依家庭经济状况或实际困难分类救助。 -/
def socialAssistanceClassification9 (listedEligibleGroup householdEconomicCircumstances actualHardship tailoredAid : Bool) : Bool := listedEligibleGroup && (householdEconomicCircumstances || actualHardship) && tailoredAid
theorem socialAssistanceClassification9Positive : socialAssistanceClassification9 true false true true = true := rfl
example : socialAssistanceClassification9 true false true true = true := rfl
example : socialAssistanceClassification9 true false false true = false := rfl

end LocalLaw.«上海市».«本级».«上海市社会救助条例».Extra9
