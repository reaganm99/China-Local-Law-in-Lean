import Std

/- 《镇江市农贸市场管理条例》
镇江市人民代表大会常务委员会 · 索引公布日 2023-08-08，施行日 2023-11-01
https://flk.npc.gov.cn/detail?id=ff8081818a22132f018a25384b010854
-/

namespace LocalLaw.«江苏省».«镇江市».«镇江市农贸市场管理条例»

/- 原文
第二十四条　农贸市场开办者应当按照农贸市场建设规范，在市场内设置农民自产自销交易区，用于农民销售自产的食用农产品并免收场地使用费。
入场销售自产食用农产品的农民，可以不与农贸市场开办者订立合同，但应当服从管理，保证农产品质量安全，遵守市场经营秩序。
农贸市场开办者应当对入场销售自产食用农产品的农民的身份信息、产品信息、产地信息进行登记，加强对自产自销交易区摊位使用的日常管理，防止摊位被非法占用。
-/

/- 自产自销农民的入场要求。对入场销售自产食用农产品的农民不要求订立合同，但保留管理、质量安全和经营秩序要求 -/
def selfProducedSaleRequirementsMet (obeysManagement ensuresQualitySafety obeysOrder : Bool) : Bool :=
  obeysManagement && ensuresQualitySafety && obeysOrder

theorem selfProducedSaleRequiresMarketDuties (management safety order : Bool)
    (h : selfProducedSaleRequirementsMet management safety order = true) :
    management = true ∧ safety = true ∧ order = true := by
  simpa [selfProducedSaleRequirementsMet, Bool.and_eq_true, and_assoc] using h

example : selfProducedSaleRequirementsMet true true true = true := by decide
example : selfProducedSaleRequirementsMet true false true = false := by decide

/- 原文
第二十七条　场内经营者、消费者以及其他人员进入农贸市场，应当遵守农贸市场管理规定，在指定的区域内停放车辆。
进入农贸市场装卸货物的车辆，应当按照农贸市场有关规定在指定的时间和区域进行装卸。除装卸货物外的其他车辆不得驶入农贸市场经营区域。
-/

/- 进入农贸市场经营区域的装卸车辆。装卸货物须在指定的时间和区域进行，其他车辆不得驶入经营区域 -/
def marketLoadingRequirementsMet (loading designatedTime designatedArea : Bool) : Bool :=
  loading && designatedTime && designatedArea

theorem loadingRequiresDesignatedTimeAndArea (loading time area : Bool)
    (h : marketLoadingRequirementsMet loading time area = true) :
    loading = true ∧ time = true ∧ area = true := by
  simpa [marketLoadingRequirementsMet, Bool.and_eq_true, and_assoc] using h

example : marketLoadingRequirementsMet true true true = true := by decide
example : marketLoadingRequirementsMet false true true = false := by decide
example : marketLoadingRequirementsMet true true false = false := by decide

end LocalLaw.«江苏省».«镇江市».«镇江市农贸市场管理条例»


/- 《镇江市农贸市场管理条例》
镇江市人民代表大会常务委员会 · 索引公布日 2023-08-08，施行日 2023-11-01
https://flk.npc.gov.cn/detail?id=ff8081818a22132f018a25384b010854
-/

namespace LocalLaw.«江苏省».«镇江市».«镇江市农贸市场管理条例».Extra17

/- 原文
第十七条　农贸市场开办者应当履行下列公共安全管理责任：
（一）建立并落实消防安全管理制度，按照标准配置消防设施、器材，设置消防安全标志，定期组织消防安全检查，确保疏散通道、安全出口、消防车通道畅通以及消防设施正常运行；
（二）建立并落实农贸市场建筑用房、电梯、水电气等设施设备的安全管理制度，定期检查，发现安全隐患及时处理；
（三）定期进行生产安全事故隐患排查治理，如实记录事故隐患排查治理情况，并在农贸市场内公布；
（四）按照规定安装符合标准的视频安防监控设备，定期检验维修，保持设备正常运行；
（五）配备专（兼）职安保人员，维护市场治安秩序；
（六）法律、法规规定的其他公共安全管理责任。
-/

/- 开办者消防、一般设施管理、隐患公布及其他法定责任。开办者须建立并落实消防管理制度，按标准配置设备、设置标志，定期检查并保持疏散通道、安全出口、消防车通道畅通以及消防设施正常运行。开办者须建立并落实设施设备安全管理制度，定期检查并及时处理发现的隐患，同时定期排查治理生产安全事故隐患，如实记录并在市场内公布。有其他法定公共安全管理责任的，还须履行该责任。 -/
def marketFireSafetyDutiesMet
    (managementSystemEstablished systemImplemented standardFireEquipment fireSafetySigns
      periodicChecks egressClear exitsClear fireAccessClear facilitiesOperational : Bool) :
    Bool :=
  managementSystemEstablished && systemImplemented && standardFireEquipment &&
    fireSafetySigns && periodicChecks && egressClear && exitsClear && fireAccessClear &&
    facilitiesOperational

example : marketFireSafetyDutiesMet true true true true true true true true true = true := by decide
example : marketFireSafetyDutiesMet true true true true true true false true true = false := by decide

def marketMaintenanceDutiesMet
    (managementSystemEstablished systemImplemented periodicFacilityChecks
      identifiedHazards timelyHandling periodicHazardManagement truthfulRecords
      postedInMarket : Bool) : Bool :=
  managementSystemEstablished && systemImplemented && periodicFacilityChecks &&
    (!identifiedHazards || timelyHandling) && periodicHazardManagement &&
    truthfulRecords && postedInMarket

theorem marketDisclosureRequired :
    marketMaintenanceDutiesMet true true true true true true true false = false := by decide

example : marketMaintenanceDutiesMet true true true false false true true true = true := by decide
example : marketMaintenanceDutiesMet true true true true false true true true = false := by decide

def additionalPublicSafetyDutiesMet
    (hasOtherStatutoryDuties performsOtherStatutoryDuties : Bool) : Bool :=
  !hasOtherStatutoryDuties || performsOtherStatutoryDuties

example : additionalPublicSafetyDutiesMet true true = true := by decide
example : additionalPublicSafetyDutiesMet true false = false := by decide

/- 原文
第二十六条　发生重大传染病、动物疫病等突发公共卫生事件时，农贸市场开办者应当依照有关法律、法规和应急预案要求立即报告，并依法采取限制人员流动、关闭市场等控制措施，场内经营者应当及时封存被污染的食用农产品和相关设备设施。
-/

/- 开办者的立即报告义务。发生本条所指突发公共卫生事件时，开办者须按照有关法律、法规和应急预案要求立即报告。 -/
inductive MarketReportStatus where
  | absent | late | immediate
  deriving DecidableEq

def marketReportingDutyMet
    (qualifyingEmergency : Bool) (status : MarketReportStatus)
    (reportFollowsApplicableRequirements : Bool) : Bool :=
  !qualifyingEmergency ||
    (decide (status = .immediate) && reportFollowsApplicableRequirements)

theorem lateReportDoesNotDischargeDuty (followsRequirements : Bool) :
    marketReportingDutyMet true .late followsRequirements = false := by
  cases followsRequirements <;> decide

example : marketReportingDutyMet true .immediate true = true := by decide
example : marketReportingDutyMet true .immediate false = false := by decide

end LocalLaw.«江苏省».«镇江市».«镇江市农贸市场管理条例».Extra17
