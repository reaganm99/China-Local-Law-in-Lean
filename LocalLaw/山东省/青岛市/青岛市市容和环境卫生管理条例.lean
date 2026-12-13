import Std

/- 《青岛市市容和环境卫生管理条例》
青岛市人民代表大会常务委员会 · 索引公布日 2026-07-23，施行日 2026-08-15
https://flk.npc.gov.cn/detail?id=ff8081819ff54ab801a023556b0d5724
-/

namespace LocalLaw.«山东省».«青岛市».«青岛市市容和环境卫生管理条例»

/- 原文
第九条　本条例规定的行政处罚以及与行政处罚有关的行政强制措施，除另有规定外，由市、区（市）城市管理行政执法部门（或者综合执法部门，下同）依法实施。
-/

/- 全文。处罚及有关强制措施由市区市执法部门依法实施，另有规定除外。 -/
def municipalEnforcementAuthority9 (cityDistrictEnforcement penalty relatedCompulsion otherwiseProvided : Bool) : Bool := cityDistrictEnforcement && (penalty || relatedCompulsion) && !otherwiseProvided
theorem municipalEnforcementAuthority9Positive : municipalEnforcementAuthority9 true false true false = true := rfl
example : municipalEnforcementAuthority9 true false true false = true := rfl
example : municipalEnforcementAuthority9 true false true true = false := rfl

/- 原文
第六十三条　对侮辱殴打环境卫生工人、非法倾倒废弃物情节严重、暴力阻碍查处违法建（构）筑物等严重违反市容和环境卫生管理秩序的行为，执法部门在适用一般程序作出行政处罚决定后，可以按照国家和省有关规定纳入信用评价管理。
-/

/- 全文。严重违规经一般程序作出处罚决定后，执法部门可依国家及省规定纳入信用评价。 -/
def seriousSanitationCredit63 (seriousListedViolation ordinaryProcedure penaltyDecision nationalProvincialCreditRules enforcementDepartment : Bool) : Bool := seriousListedViolation && ordinaryProcedure && penaltyDecision && nationalProvincialCreditRules && enforcementDepartment
theorem seriousSanitationCredit63Positive : seriousSanitationCredit63 true true true true true = true := rfl
example : seriousSanitationCredit63 true true true true true = true := rfl
example : seriousSanitationCredit63 true false true true true = false := rfl

end LocalLaw.«山东省».«青岛市».«青岛市市容和环境卫生管理条例»
