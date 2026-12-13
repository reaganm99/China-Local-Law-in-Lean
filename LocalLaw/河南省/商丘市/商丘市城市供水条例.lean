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


/- 《商丘市城市供水条例》
商丘市人民代表大会常务委员会 · 索引公布日 2026-08-15，施行日 2026-08-15
https://flk.npc.gov.cn/detail?id=ff8081819ff54a6401a0807ea65172db
-/

namespace LocalLaw.«河南省».«商丘市».«商丘市城市供水条例».Extra12

/- 原文
第十二条　经验收合格的新建、改建、扩建的城市供水设施，建设单位应当进行清洗、消毒，并经具有相应资质的水质检测机构对水质进行检测，检测合格后，方可投入使用。
-/

/- 经验收合格的新建、改建、扩建城市供水设施。建设单位履行清洗和消毒义务，经相应资质机构检测水质且检测合格后方可投入使用。 -/
inductive WaterFacilityProject where
  | newBuild | reconstruction | expansion | other

def waterFacilityUseGate (project : WaterFacilityProject)
    (accepted cleaned disinfected qualifiedAgency waterPassed : Bool) : Bool :=
  match project with
  | .newBuild | .reconstruction | .expansion =>
      accepted && cleaned && disinfected && qualifiedAgency && waterPassed
  | .other => false

theorem qualifiedTestingAgencyRequired :
    waterFacilityUseGate .newBuild true true true false true = false := rfl

example : waterFacilityUseGate .expansion true true true true true = true := rfl
example : waterFacilityUseGate .reconstruction true true false true true = false := rfl

/- 原文
第二十六条　城市公共供水企业应当根据供用水合同约定，按照规范、安全、便民的原则，提供供水服务，履行下列义务：
（一）使用符合国家、省有关饮用水卫生安全标准的净水剂、消毒剂等产品，并按照卫生规范要求定期对城市公共供水设施进行清洗、消毒及维护；
（二）公开业务受理范围、办事程序、受理时限、服务承诺、投诉电话以及收费标准等服务内容，设立用户服务中心和二十四小时服务热线，向用户提供“一站式”服务，接受用户咨询、求助及投诉，并在规定时间内给予解决或者答复，不予受理的应当明确告知理由；
（三）及时办理开户、更名、增加用水容量、改变用水性质、改变水表安装位置、非居民用户中止用水或者恢复用水等用户申请事项；
（四）法律、法规规定以及合同约定的其他义务。
-/

/- 公共供水企业服务及用户事项处理义务。按合同及规范、安全、便民原则服务；使用符合标准的产品并按卫生规范定期清洗、消毒及维护；公开列明信息，设中心和二十四小时热线，提供一站式服务，接受用户咨询、求助和投诉，在规定时间内解决或答复，不予受理时说明理由；及时办理列明申请并履行其他法定及合同义务。 -/
def waterUserHandling (accepted timelyResolved timelyAnswered rejectionReason : Bool) : Bool :=
  if accepted then timelyResolved || timelyAnswered else rejectionReason

structure WaterServiceChecks where
  contractService : Bool
  standardSafeConvenient : Bool
  compliantProducts : Bool
  periodicSanitaryCare : Bool
  disclosedServiceContents : Bool
  userServiceCenter : Bool
  hotlineHours : Nat
  oneStopService : Bool
  takesInquiriesHelpComplaints : Bool
  timelyApplications : Bool
  otherLegalContractDuties : Bool

def satisfiesWaterServiceDuties (checks : WaterServiceChecks)
    (allUserMattersHandled : Bool) : Bool :=
  checks.contractService && checks.standardSafeConvenient && checks.compliantProducts &&
  checks.periodicSanitaryCare && checks.disclosedServiceContents &&
  checks.userServiceCenter && decide (checks.hotlineHours = 24) &&
  checks.oneStopService && checks.takesInquiriesHelpComplaints && allUserMattersHandled &&
  checks.timelyApplications && checks.otherLegalContractDuties

theorem rejectionRequiresReason (resolved answered : Bool) :
    waterUserHandling false resolved answered false = false := rfl

example : waterUserHandling true false true false = true := rfl
example : waterUserHandling false true true false = false := rfl
example : satisfiesWaterServiceDuties
    ⟨true, true, true, true, true, true, 24, true, true, true, true⟩ true = true := rfl
example : satisfiesWaterServiceDuties
    ⟨true, true, true, true, true, true, 23, true, true, true, true⟩ true = false := rfl

end LocalLaw.«河南省».«商丘市».«商丘市城市供水条例».Extra12
