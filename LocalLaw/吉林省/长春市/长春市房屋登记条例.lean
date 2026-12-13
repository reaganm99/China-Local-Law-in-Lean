import Std

/- 《长春市房屋登记条例》
长春市人民代表大会常务委员会 · 索引公布日 2019-08-15，施行日 2019-08-15
https://flk.npc.gov.cn/detail?id=ff8080816f21a161016f3bd03c016e2f
-/

namespace LocalLaw.«吉林省».«长春市».«长春市房屋登记条例»

/- 原文
第二十一条　房屋权属证书和登记证明记载的内容与房屋登记簿不一致的，除有证据证明房屋登记簿确有错误外，以房屋登记簿为准。
-/

/- 全文。证书或登记证明与登记簿冲突，以登记簿为准，证明确有错误除外。 -/
def registerPriority21 (documentsConflict evidenceRegisterWrong : Bool) : Bool := documentsConflict && !evidenceRegisterWrong
theorem registerPriority21Positive : registerPriority21 true false = true := rfl
example : registerPriority21 true false = true := rfl
example : registerPriority21 true true = false := rfl

/- 原文
第四十七条　对符合设立条件的最高额抵押权登记，除应当按本条例第三十八条规定在房屋登记簿上予以记载外，登记机构还应当将最高债权额、债权确定的期间记载于房屋登记簿，并明确记载其为最高额抵押权。
-/

/- 全文。最高额抵押权满足设立条件时另记最高债权额、确定期间和类型。 -/
def securedMaximumRegistration47 (qualifiedMaximumMortgage baseRecord maximumDebtAmount determinationPeriod identifiedAsMaximum : Bool) : Bool := qualifiedMaximumMortgage && baseRecord && maximumDebtAmount && determinationPeriod && identifiedAsMaximum
theorem securedMaximumRegistration47Positive : securedMaximumRegistration47 true true true true true = true := rfl
example : securedMaximumRegistration47 true true true true true = true := rfl
example : securedMaximumRegistration47 true true true false true = false := rfl

end LocalLaw.«吉林省».«长春市».«长春市房屋登记条例»
