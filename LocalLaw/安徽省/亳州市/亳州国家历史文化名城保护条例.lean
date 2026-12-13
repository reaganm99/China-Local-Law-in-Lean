import Std

/- 《亳州国家历史文化名城保护条例》
亳州市人民代表大会常务委员会 · 索引公布日 2017-11-20，施行日 2018-01-01
https://flk.npc.gov.cn/detail?id=4028abcc612777930161282221016402
-/

namespace LocalLaw.«安徽省».«亳州市».«亳州国家历史文化名城保护条例»

/- 原文
第二十四条　建立历史建筑保护责任人制度。历史建筑的保护责任人按照下列规定确定：
（一）国有历史建筑，其代管人为保护责任人；没有代管人的，其使用权人为保护责任人；代管人、使用权人均不明确的，由市城乡规划主管部门会同文物主管部门、房产主管部门指定保护责任人，并予以公示；
（二）非国有历史建筑，其所有权人为保护责任人；所有权人下落不明或者权属不清的，代管人为保护责任人；无代管人的，使用人为保护责任人。所有权人、代管人、使用人均不明确的，由市城乡规划主管部门会同文物主管部门、房产主管部门指定保护责任人，并予以公示。
-/

/- 历史建筑保护责任人的指定和公示。国有建筑的代管人、使用权人均不明确，或者非国有建筑的所有权人、代管人、使用人均不明确时，三主管部门协同指定责任人并公示 -/
def designationAndPublicationRequired (stateOwned ownerIdentified custodianIdentified
    userIdentified : Bool) : Bool :=
  (stateOwned || !ownerIdentified) && !custodianIdentified && !userIdentified

theorem knownCustodianPrecludesDesignation (stateOwned ownerIdentified userIdentified : Bool) :
    designationAndPublicationRequired stateOwned ownerIdentified true userIdentified = false := by
  cases stateOwned <;> cases ownerIdentified <;> rfl

example : designationAndPublicationRequired true true false false = true := by decide
example : designationAndPublicationRequired false false false false = true := by decide
example : designationAndPublicationRequired false true false false = false := by decide

end LocalLaw.«安徽省».«亳州市».«亳州国家历史文化名城保护条例»
