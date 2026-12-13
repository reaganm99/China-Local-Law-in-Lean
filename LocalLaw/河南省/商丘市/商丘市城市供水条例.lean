import Std

/- 《商丘市城市供水条例》
商丘市人民代表大会常务委员会 · 索引公布日 2026-08-15，施行日 2026-08-15
https://flk.npc.gov.cn/detail?id=ff8081819ff54a6401a0807ea65172db
-/

namespace LocalLaw.«河南省».«商丘市».«商丘市城市供水条例»

/- 原文
第十一条　用水单位自行建设的与城市公共供水管道连接的管道及其附属设施，其设计方案技术审查和竣工验收应当有城市公共供水企业参与；验收合格后，方可与城市公共供水管网连接使用。
-/

/- 用水单位自建连接设施的审查与验收。用水单位自建的连接管道及附属设施，公共供水企业须参与技术审查和竣工验收。连接使用以验收合格为前提。 -/
def meetsConnectionRequirements
    (supplierInDesignReview supplierInAcceptance acceptancePassed : Bool) : Bool :=
  supplierInDesignReview && supplierInAcceptance && acceptancePassed

theorem reviewAndParticipationDoNotReplaceAcceptance
    (designParticipation acceptanceParticipation : Bool) :
    meetsConnectionRequirements designParticipation acceptanceParticipation false = false := by
  simp [meetsConnectionRequirements]

example : meetsConnectionRequirements true true true = true := by decide
example : meetsConnectionRequirements true false true = false := by decide

/- 原文
第二十五条　城市公共供水企业应当与用户依法签订供用水合同，主要内容包括：水质水压标准、收费标准、结算方式、服务范围、供水设施维护责任、违约责任以及约定的其他事项。
-/

/- 公共供水企业与用户的供用水合同。合同须依法签订，列入水质水压标准、收费标准、结算方式、服务范围、设施维护责任、违约责任及双方约定的其他事项。 -/
def meetsWaterContractRequirements
    (lawfullySigned qualityAndPressure rates settlement serviceScope maintenance breach
      agreedOtherTermsIncluded : Bool) : Bool :=
  lawfullySigned && qualityAndPressure && rates && settlement && serviceScope &&
    maintenance && breach && agreedOtherTermsIncluded

theorem missingBreachTermsFailsContractRequirements (otherTerms : Bool) :
    meetsWaterContractRequirements true true true true true true false otherTerms = false := by
  simp [meetsWaterContractRequirements]

example : meetsWaterContractRequirements true true true true true true true true = true := by decide
example : meetsWaterContractRequirements true true true false true true true true = false := by decide

/- 原文
第三十七条　二次供水设施管理单位对二次供水水质每半年至少检测一次；对二次供水设施每半年至少清洗、消毒一次，并建立清洗、消毒档案。
二次供水设施管理单位应当于清洗、消毒三日前在供水区域内发布公告，清洗、消毒后应当委托具有相应资质的水质检测机构对水质进行检测，检测合格后方可投入使用，将检测结果记入相关档案，并向用户公开。
-/

/- 二次供水定期维护与复用的管理条件。每半年至少各检测、清洗消毒一次，建立档案。清洗消毒三日前在供水区域公告，完成后由有资质机构检测合格才可复用，并记录和公开结果。 -/
def meetsHalfYearDuties (tests cleaningAndDisinfection : Nat) (maintenanceArchived : Bool) : Bool :=
  decide (1 ≤ tests ∧ 1 ≤ cleaningAndDisinfection) && maintenanceArchived

def meetsResumptionRequirements
    (noticeDays : Nat) (localNotice qualifiedTestingAfterCleaning passed archived published : Bool) :
    Bool :=
  decide (3 ≤ noticeDays) && localNotice && qualifiedTestingAfterCleaning && passed && archived &&
    published

theorem cleaningNoticeBoundary :
    meetsResumptionRequirements 3 true true true true true = true ∧
      meetsResumptionRequirements 2 true true true true true = false := by decide

example : meetsHalfYearDuties 1 1 true = true := by decide
example : meetsHalfYearDuties 2 0 true = false := by decide
example : meetsResumptionRequirements 3 true true false true true = false := by decide

end LocalLaw.«河南省».«商丘市».«商丘市城市供水条例»
