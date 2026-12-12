import Std

/- 《江苏省中医药条例》
江苏省人民代表大会常务委员会 · 索引公布日 2020-07-31，施行日 2020-10-01
https://flk.npc.gov.cn/detail?id=ff808081749157b201749a06ea2403e4
-/

namespace LocalLaw.«江苏省».«本级».«江苏省中医药条例»

/- 原文
第五十九条　县级以上地方人民政府应当将中医药事业发展经费进行预算单列，加大对中医药事业发展的投入力度；落实对政府举办的中医医疗机构投入倾斜政策，制定有利于促进中医医疗机构发挥中医药特色医疗服务的补偿办法。
政府安排的中医药事业发展经费，应当专项用于扶持中医药事业的发展。
-/

/- 政府安排的中医药事业发展经费。县级以上地方人民政府应当将中医药事业发展经费预算单列。政府安排的该类经费应专项用于扶持中医药事业发展。 -/
def article59FundingRequirements (separateBudget dedicatedUse : Bool) : Bool :=
  separateBudget && dedicatedUse

theorem separateBudgetStillRequiresDedicatedUse (dedicatedUse : Bool) :
    article59FundingRequirements true dedicatedUse = dedicatedUse := by
  rfl

example : article59FundingRequirements true true = true := by decide
example : article59FundingRequirements true false = false := by decide

/- 原文
第六十二条　设区的市人民政府及其有关部门制定基本医疗保险支付政策，县级以上地方人民政府及其有关部门制定药物政策等其他医药卫生政策，应当有中医药主管部门参加。
县级以上地方人民政府有关部门应当按照国家规定，将符合条件的中医医疗机构纳入基本医疗保险定点医疗机构范围。省人民政府有关部门应当将符合条件的中医诊疗项目、中成药、中药饮片和医疗机构中药制剂纳入基本医疗保险基金支付范围。
-/

/- 中医药主管部门参与政策制定。设区的市人民政府及其有关部门制定医保支付政策，县级以上地方人民政府及其有关部门制定药物政策等其他医药卫生政策，均应有中医药主管部门参加。 -/
def article62ParticipationRequired
    (municipalPaymentPolicy countyOrHigherOtherHealthPolicy : Bool) : Bool :=
  municipalPaymentPolicy || countyOrHigherOtherHealthPolicy

theorem participationForMunicipalPaymentPolicy (otherHealthPolicy : Bool) :
    article62ParticipationRequired true otherHealthPolicy = true := by
  rfl

example : article62ParticipationRequired false true = true := by decide
example : article62ParticipationRequired false false = false := by decide

end LocalLaw.«江苏省».«本级».«江苏省中医药条例»
