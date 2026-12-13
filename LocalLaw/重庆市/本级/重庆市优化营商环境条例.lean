import Std

/- 《重庆市优化营商环境条例》
重庆市人民代表大会常务委员会 · 索引公布日 2021-03-31，施行日 2021-07-01
https://flk.npc.gov.cn/detail?id=ff80808177e75f880178ca1542267f8d
-/

namespace LocalLaw.«重庆市».«本级».«重庆市优化营商环境条例»

/- 原文
第二十一条　国家市场准入负面清单以外的领域，各类市场主体均可以依法平等进入，市、区县（自治县）人民政府及其有关部门不得另行制定市场准入性质的负面清单；国家外商投资准入负面清单以外的领域，按照内外资一致的原则实施管理。
市、区县（自治县）人民政府根据城市发展定位、产业规划以及环保安全等相关规定，按照规定程序制定产业引导政策，并向社会公开。
-/

/- 产业引导政策制定及公开。市、区县政府制定产业引导政策，应以相关发展定位、产业规划和环保安全规定为依据，履行规定程序，并向社会公开。 -/
def industryPolicyProcedure (basedOnRelevantRules prescribedProcedure publicDisclosure : Bool) : Bool :=
  basedOnRelevantRules && prescribedProcedure && publicDisclosure

theorem industryPolicyRequiresPublication (basedOnRelevantRules prescribedProcedure publicDisclosure : Bool)
    (h : publicDisclosure = false) :
    industryPolicyProcedure basedOnRelevantRules prescribedProcedure publicDisclosure = false := by
  simp [industryPolicyProcedure, h]

example : industryPolicyProcedure true true true = true := by decide
example : industryPolicyProcedure true true false = false := by decide

/- 原文
第七十九条　公用企事业单位、中介服务机构和行业协会商会损害营商环境的，除依照有关法律、法规规定承担相应责任外，有关部门应当将其违法情况纳入信用信息公示系统和信用信息共享平台。
-/

/- 违法情况纳入两套信用信息系统。所列单位损害营商环境后，有关部门应将违法情况纳入信用信息公示系统和信用信息共享平台。 -/
def creditRecordingComplete (inDisclosureSystem inSharingPlatform : Bool) : Bool :=
  inDisclosureSystem && inSharingPlatform

theorem creditRecordingRequiresSharingPlatform (inDisclosureSystem inSharingPlatform : Bool)
    (h : inSharingPlatform = false) :
    creditRecordingComplete inDisclosureSystem inSharingPlatform = false := by
  simp [creditRecordingComplete, h]

example : creditRecordingComplete true true = true := by decide
example : creditRecordingComplete true false = false := by decide

end LocalLaw.«重庆市».«本级».«重庆市优化营商环境条例»


/- 《重庆市优化营商环境条例》
重庆市人民代表大会常务委员会 · 索引公布日 2021-03-31，施行日 2021-07-01
https://flk.npc.gov.cn/detail?id=ff80808177e75f880178ca1542267f8d
-/

namespace LocalLaw.«重庆市».«本级».«重庆市优化营商环境条例».Extra52

/- 原文
第五十二条　本市通过国际贸易"单一窗口"，为申报人提供进出口货物申报、运输工具申报、税费支付、贸易许可和原产地证书申领等全流程电子化服务，完善在线收付汇、出口退税申报等功能，支持扩大跨部门联网核查监管证件范围。
本市依托国际贸易"单一窗口"，推动跨境跨区域合作，推进全链条信息共享和业务协同，促进信息互联互通，便利企业开展跨境业务。
-/

/- 贸易单一窗口服务。提供电子申报、税费支付及证书申请，完善外汇和出口退税，扩大联网核验并推进跨境跨区协作共享。 -/
def externalTradeSingleWindowServices (electronicGoodsAndVehicleDeclarations electronicDutyPayments electronicPermitAndOriginApplications onlineForeignExchangeAndRefunds broaderInteragencyVerification crossBorderRegionalCooperation fullChainInformationSharing : Bool) : Bool :=
  electronicGoodsAndVehicleDeclarations && electronicDutyPayments && electronicPermitAndOriginApplications && onlineForeignExchangeAndRefunds && broaderInteragencyVerification && crossBorderRegionalCooperation && fullChainInformationSharing

theorem externalTradeSingleWindowServicesIff (electronicGoodsAndVehicleDeclarations electronicDutyPayments electronicPermitAndOriginApplications onlineForeignExchangeAndRefunds broaderInteragencyVerification crossBorderRegionalCooperation fullChainInformationSharing : Bool) :
    externalTradeSingleWindowServices electronicGoodsAndVehicleDeclarations electronicDutyPayments electronicPermitAndOriginApplications onlineForeignExchangeAndRefunds broaderInteragencyVerification crossBorderRegionalCooperation fullChainInformationSharing = true ↔ electronicGoodsAndVehicleDeclarations = true ∧ electronicDutyPayments = true ∧ electronicPermitAndOriginApplications = true ∧ onlineForeignExchangeAndRefunds = true ∧ broaderInteragencyVerification = true ∧ crossBorderRegionalCooperation = true ∧ fullChainInformationSharing = true := by
  simp [externalTradeSingleWindowServices, Bool.and_eq_true, and_assoc]

example : externalTradeSingleWindowServices true true true true true true true = true := by decide
example : externalTradeSingleWindowServices false true true true true true true = false := by decide
example : externalTradeSingleWindowServices true false true true true true true = false := by decide
example : externalTradeSingleWindowServices true true false true true true true = false := by decide
example : externalTradeSingleWindowServices true true true false true true true = false := by decide
example : externalTradeSingleWindowServices true true true true false true true = false := by decide
example : externalTradeSingleWindowServices true true true true true false true = false := by decide
example : externalTradeSingleWindowServices true true true true true true false = false := by decide

end LocalLaw.«重庆市».«本级».«重庆市优化营商环境条例».Extra52
