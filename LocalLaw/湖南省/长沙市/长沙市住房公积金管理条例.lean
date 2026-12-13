import Std

/- 《长沙市住房公积金管理条例》
长沙市人民代表大会常务委员会 · 索引公布日 2009-05-29
https://flk.npc.gov.cn/detail?id=4028abcc612777930161282049af61dc
-/

namespace LocalLaw.«湖南省».«长沙市».«长沙市住房公积金管理条例»

/- 原文
第三十五条　管理中心应当在办公场所、服务网站公开住房公积金贷款的条件、程序，在有效防范风险的前提下，住房公积金贷款手续应当简便、快捷。
-/

/- 全文。公积金中心在办公处及网站公开条件程序，防范风险下简化提速。 -/
def housingFundLoanDisclosure35 (managementCenter publishedAtOffice publishedOnWebsite disclosesConditionsProcedures safeguardsRisk efficientProcess : Bool) : Bool := managementCenter && publishedAtOffice && publishedOnWebsite && disclosesConditionsProcedures && safeguardsRisk && efficientProcess
theorem housingFundLoanDisclosure35Positive : housingFundLoanDisclosure35 true true true true true true = true := rfl
example : housingFundLoanDisclosure35 true true true true true true = true := rfl
example : housingFundLoanDisclosure35 true true false true true true = false := rfl

end LocalLaw.«湖南省».«长沙市».«长沙市住房公积金管理条例»
