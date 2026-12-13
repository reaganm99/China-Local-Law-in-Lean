import Std

/- 《自贡市井盐历史文化保护条例》
自贡市人民代表大会常务委员会 · 索引公布日 2018-12-25，施行日 2019-03-01
https://flk.npc.gov.cn/detail?id=2c90e5ba65c68cf70167eec960434d9c
-/

namespace LocalLaw.«四川省».«自贡市».«自贡市井盐历史文化保护条例»

/- 原文
第十九条　井盐历史文化资源保护范围内，不得进行其他建设工程或者爆破、钻探、挖掘等作业。因特殊情况需要在井盐历史文化资源保护范围内进行其他建设工程或者爆破、钻探、挖掘等作业的，必须保证井盐历史文化资源的安全，并经县级人民政府批准，批准前应当征得市文化行政主管部门同意。
-/

/- 保护范围内其他建设工程的例外批准程序。保护范围内因特殊情况确需进行其他建设工程的，须保证资源安全，由县级人民政府批准，且批准前须取得市文化行政主管部门同意。 -/
def constructionExceptionSatisfied
    (specialNeed resourceSafety countyApproval priorMunicipalConsent : Bool) : Bool :=
  specialNeed && resourceSafety && countyApproval && priorMunicipalConsent

theorem priorMunicipalConsentRequired (specialNeed resourceSafety countyApproval : Bool) :
    constructionExceptionSatisfied specialNeed resourceSafety countyApproval false = false := by
  cases specialNeed <;> cases resourceSafety <;> cases countyApproval <;> decide

example : constructionExceptionSatisfied true true true true = true := by decide
example : constructionExceptionSatisfied true true true false = false := by decide

/- 原文
第三十四条　违反本条例规定，在保护范围内存放易燃、易爆、易腐蚀物品危及井盐历史文化资源安全的，由公安机关责令改正；造成安全事故，对直接负责的主管人员和其他直接责任人员依法给予处理。
-/

/- 已认定违反本条的责令改正与事故责任处理。公安机关对本条规定的违法存放责令改正。造成安全事故的，对直接负责的主管人员及其他直接责任人员依法作进一步处理。 -/
def enforcementForProhibitedStorage (violation causedAccident : Bool) : Bool × Bool :=
  (violation, violation && causedAccident)

theorem correctionWithoutAccidentHandling :
    enforcementForProhibitedStorage true false = (true, false) := by decide

example : enforcementForProhibitedStorage true true = (true, true) := by decide
example : enforcementForProhibitedStorage false true = (false, false) := by decide

end LocalLaw.«四川省».«自贡市».«自贡市井盐历史文化保护条例»
