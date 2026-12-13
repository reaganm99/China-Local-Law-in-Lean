import Std

/- 《郑州市农业投资保障条例》
郑州市人民代表大会常务委员会 · 索引公布日 2010-12-20
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127dbb1791a84
-/

namespace LocalLaw.«河南省».«郑州市».«郑州市农业投资保障条例»

/- 原文
第十一条　上级人民政府或有关部门拨付的用于农业投资项目的资金，不计入本级财政经常性农业投资。
-/

/- 全文。上级政府或部门农业项目拨款不纳入本级经常性农业投资。 -/
def agricultureFundingExcluded11 (higherGovernment higherDepartment appropriation agriculturalProject : Bool) : Bool := (higherGovernment || higherDepartment) && appropriation && agriculturalProject
theorem agricultureFundingExcluded11Positive : agricultureFundingExcluded11 false true true true = true := rfl
example : agricultureFundingExcluded11 false true true true = true := rfl
example : agricultureFundingExcluded11 true false true false = false := rfl

end LocalLaw.«河南省».«郑州市».«郑州市农业投资保障条例»
