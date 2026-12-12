import Std

/- 《苏州市禁止开山采石条例》
苏州市人民代表大会常务委员会 · 索引公布日 2022-10-12，施行日 2023-01-01
https://flk.npc.gov.cn/detail?id=ff808181842c27da018435dd08fd1786
-/

namespace LocalLaw.«江苏省».«苏州市».«苏州市禁止开山采石条例»

/- 原文
第四条　在本市行政区域内的山体必须严加保护，禁止非法开山采石，非经省人民政府同意，不得新建开山采石企业和宕口。
-/

/- 开山采石新建限制。在本市行政区域内，新建开山采石企业或宕口须经省人民政府同意 -/
def newQuarryProhibition (withinCity newEnterprise newQuarry provincialConsent : Bool) : Bool :=
  withinCity && (newEnterprise || newQuarry) && !provincialConsent

theorem newQuarryEstablishmentForbiddenWithoutProvincialConsent
    (withinCity newEnterprise newQuarry provincialConsent : Bool) :
    newQuarryProhibition withinCity newEnterprise newQuarry provincialConsent = true ↔
      withinCity = true ∧ (newEnterprise = true ∨ newQuarry = true) ∧
        provincialConsent = false := by
  cases withinCity <;> cases newEnterprise <;> cases newQuarry <;> cases provincialConsent <;> decide

example : newQuarryProhibition true false true false = true := rfl
example : newQuarryProhibition true true false true = false := rfl

/- 原文
第十二条　依照本条例第九条、第十条第二款规定应当给予行政处罚而不给予行政处罚的，上级自然资源主管部门有权责令改正或者直接给予行政处罚。
-/

/- 上级自然资源主管部门处罚监督。应依第九条或第十条第二款处罚而未处罚时，上级自然资源主管部门可责令改正或直接处罚 -/
def superiorPenaltyIntervention (requiredByArticle9 requiredByArticle10Paragraph2 imposed : Bool) :
    Bool :=
  (requiredByArticle9 || requiredByArticle10Paragraph2) && !imposed

theorem omittedRequiredPenaltyEnablesSuperiorIntervention
    (requiredByArticle9 requiredByArticle10Paragraph2 imposed : Bool) :
    superiorPenaltyIntervention requiredByArticle9 requiredByArticle10Paragraph2 imposed = true ↔
      (requiredByArticle9 = true ∨ requiredByArticle10Paragraph2 = true) ∧ imposed = false := by
  cases requiredByArticle9 <;> cases requiredByArticle10Paragraph2 <;> cases imposed <;> decide

example : superiorPenaltyIntervention false true false = true := rfl
example : superiorPenaltyIntervention true false true = false := rfl

end LocalLaw.«江苏省».«苏州市».«苏州市禁止开山采石条例»
