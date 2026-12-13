import Std

/- 《内蒙古自治区精神卫生条例》
内蒙古自治区人民代表大会常务委员会 · 索引公布日 2020-11-26，施行日 2021-05-01
https://flk.npc.gov.cn/detail?id=ff8081817b63b679017b70ef63d1077a
-/

namespace LocalLaw.«内蒙古自治区».«本级».«内蒙古自治区精神卫生条例»

/- 原文
第四十一条　精神卫生医疗机构收治的身份不明的严重精神障碍患者，其应急医疗产生的急救费用可以从盟行政公署、设区的市人民政府设立的疾病应急救助基金中支付。
-/

/- 疾病应急救助基金的支付权限。对本条所述急救费用，盟行政公署或者设区的市人民政府设立的疾病应急救助基金可以支付。 -/
inductive FundFounder where
  | leagueAdministrativeOffice | districtedCityGovernment | other

def listedFundFounder : FundFounder → Bool
  | .leagueAdministrativeOffice | .districtedCityGovernment => true
  | .other => false

def mayPayUnderArticle41 (expenseWithinArticle : Bool) (founder : FundFounder) : Bool :=
  expenseWithinArticle && listedFundFounder founder

theorem listedFundFounderForEmergencyExpense (expenseWithinArticle : Bool) (founder : FundFounder) :
    mayPayUnderArticle41 expenseWithinArticle founder = true ↔
      expenseWithinArticle = true ∧
        (founder = .leagueAdministrativeOffice ∨ founder = .districtedCityGovernment) := by
  cases expenseWithinArticle <;> cases founder <;> simp [mayPayUnderArticle41, listedFundFounder]

example : mayPayUnderArticle41 true .leagueAdministrativeOffice = true := rfl
example : mayPayUnderArticle41 true .districtedCityGovernment = true := rfl
example : mayPayUnderArticle41 true .other = false := rfl
example : mayPayUnderArticle41 false .districtedCityGovernment = false := rfl

end LocalLaw.«内蒙古自治区».«本级».«内蒙古自治区精神卫生条例»
