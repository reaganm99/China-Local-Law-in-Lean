import Std

/- 《上海市促进中小企业发展条例》
上海市人民代表大会常务委员会 · 索引公布日 2018-05-24，施行日 2018-06-01
https://flk.npc.gov.cn/detail?id=ff8080816eb1afb8016ebc304a233630
-/

namespace LocalLaw.«上海市».«上海市促进中小企业发展条例»

/- 原文
第十二条　市和区人民政府鼓励中小企业创造就业岗位。招用本市就业困难人员，签订一年以上劳动合同并为其缴纳社会保险费的中小企业，可以向区人力资源社会保障行政管理部门申请一定期限的资金支持。
-/

/- 就业资金支持申请。中小企业招用本市就业困难人员，签订至少十二个月的劳动合同并为其缴纳社会保险费的，可以向区人力资源社会保障行政管理部门申请一定期限的资金支持。 -/
def mayApplyForEmploymentSupport (localEmployeeWithEmploymentDifficulties : Bool)
    (contractMonths : Nat) (socialInsurancePaid : Bool) : Bool :=
  localEmployeeWithEmploymentDifficulties && decide (12 ≤ contractMonths) && socialInsurancePaid

theorem twelveMonthsSuffices :
    mayApplyForEmploymentSupport true 12 true = true := by decide

example : mayApplyForEmploymentSupport true 24 true = true := by decide
example : mayApplyForEmploymentSupport true 11 true = false := by decide
example : mayApplyForEmploymentSupport true 12 false = false := by decide

/- 原文
第十四条　市财政预算安排中小企业发展专项资金，并逐步加大资金投入力度，用于支持本市中小企业发展、改善中小企业发展环境。市中小企业发展专项资金用于小企业的资金比例应当不低于三分之一。
本市支持企业发展的其他相关专项资金应当适当向中小企业倾斜，用于中小企业的资金比例原则上不低于三分之一。
区人民政府应当根据实际情况，为中小企业提供财政支持。
-/

/- 市中小企业发展专项资金的小企业份额。对总额为正的市中小企业发展专项资金，按同一货币单位计量总额和用于小企业的金额，后者的三倍应当至少为总额。 -/
def meetsSmallEnterpriseShare (total smallEnterpriseAmount : Nat) : Bool :=
  decide (0 < total ∧ total ≤ 3 * smallEnterpriseAmount)

theorem exactThirdSuffices (amount : Nat) (positive : 0 < 3 * amount) :
    meetsSmallEnterpriseShare (3 * amount) amount = true := by
  simp [meetsSmallEnterpriseShare, positive]

example : meetsSmallEnterpriseShare 100 34 = true := by decide
example : meetsSmallEnterpriseShare 100 33 = false := by decide

end LocalLaw.«上海市».«上海市促进中小企业发展条例»
