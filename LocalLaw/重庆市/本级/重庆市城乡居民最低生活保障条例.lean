import Std

/- 《重庆市城乡居民最低生活保障条例》
重庆市人民代表大会常务委员会 · 索引公布日 2016-03-31，施行日 2016-05-01
https://flk.npc.gov.cn/detail?id=4028abcc612777930161285e50181d84
-/

namespace LocalLaw.«重庆市».«本级».«重庆市城乡居民最低生活保障条例»

/- 原文
第十二条　家庭成员人均收入，按照其提出申请前一个月核定的家庭收入除以核定的家庭人口数确定；从事农业生产的家庭成员人均收入，按照其提出申请前十二个月内家庭货币和实物的总收入（扣除直接生产经营成本）除以十二个月，再除以核定的家庭人口数确定。
-/

/- 人均收入核定。普通家庭用申请前月收入除核定人数；农业家庭按申请前十二个月净收入先除十二再除人数。模型使用货币最小单位，并在除数为零时返回缺省。 -/
def monthlyIncomePerMember (previousMonthIncome certifiedMembers : Nat) : Option Nat :=
  if certifiedMembers = 0 then none else some (previousMonthIncome / certifiedMembers)
def agriculturalIncomePerMember (yearlyGross directCost certifiedMembers : Nat) : Option Nat :=
  monthlyIncomePerMember ((yearlyGross - directCost) / 12) certifiedMembers
theorem singleMemberMonthlyIncome (previousMonthIncome : Nat) :
    monthlyIncomePerMember previousMonthIncome 1 = some previousMonthIncome := by simp [monthlyIncomePerMember]
example : agriculturalIncomePerMember 1440 240 2 = some 50 := by decide
example : agriculturalIncomePerMember 1440 240 2 ≠ some 100 := by decide
example : monthlyIncomePerMember 400 0 = none := by decide

/- 原文
第二十条　最低生活保障金额，按照共同生活的家庭成员人均收入低于当地最低生活保障标准的差额发放。
-/

/- 差额发放。家庭共同生活成员人均收入低于当地标准的差额发放。以非负金额单位表达。 -/
def livingAllowanceDifference (localStandard perMemberIncome : Nat) : Nat := localStandard - perMemberIncome
theorem livingAllowanceAtThreshold (localStandard : Nat) :
    livingAllowanceDifference localStandard localStandard = 0 := by simp [livingAllowanceDifference]
example : livingAllowanceDifference 700 500 = 200 := by decide
example : livingAllowanceDifference 700 800 = 0 := by decide

end LocalLaw.«重庆市».«本级».«重庆市城乡居民最低生活保障条例»
