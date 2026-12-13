import Std

/- 《朔州市桑干河流域生态修复与保护条例》
朔州市人民代表大会常务委员会 · 索引公布日 2023-04-07，施行日 2023-05-01
https://flk.npc.gov.cn/detail?id=ff80818187c29b5001882ca856da3bc5
-/

namespace LocalLaw.«山西省».«朔州市».«朔州市桑干河流域生态修复与保护条例»

/- 原文
第八条　市、县（市、区）生态环境主管部门应当将企业、事业单位和其他生产经营者的生态环境违法信息记入社会诚信档案，纳入信用信息共享平台，并及时向社会公布违法者名单。
-/

/- 生态环境违法信用信息处理。针对条文列明的生产经营主体，主管部门须记入社会诚信档案、纳入共享平台，并及时公布违法者名单。 -/
def fulfillsCreditInformationDuty (coveredViolation archived shared timelyPublication : Bool)
    : Bool :=
  !coveredViolation || (archived && shared && timelyPublication)

theorem omittingPublicationFails :
    fulfillsCreditInformationDuty true true true false = false := by decide

example : fulfillsCreditInformationDuty true true true true = true := by decide
example : fulfillsCreditInformationDuty true true false true = false := by decide

/- 原文
第四十一条　市、县（市、区）人民政府农业农村主管部门应当推广节水灌溉、测土配方施肥等技术以及低毒低残留农药，倡导使用生物农药，组织开展病虫害绿色防控，实施农药、化肥减量增效工作。
市、县（市、区）人民政府生态环境主管部门应当会同水行政、农业农村主管部门加强对农田灌溉退水管理，禁止农田灌溉直接退水入河。
-/

/- 农田灌溉直接退水入河。农田灌溉退水直接进入河道时，触发本款所列禁止。 -/
def prohibitsIrrigationReturn (irrigationReturn directlyDischarged entersRiver : Bool) :
    Bool :=
  irrigationReturn && directlyDischarged && entersRiver

theorem indirectReturnOutsideProhibition (entersRiver : Bool) :
    prohibitsIrrigationReturn true false entersRiver = false := by
  cases entersRiver <;> decide

example : prohibitsIrrigationReturn true true true = true := by decide
example : prohibitsIrrigationReturn true true false = false := by decide

end LocalLaw.«山西省».«朔州市».«朔州市桑干河流域生态修复与保护条例»


/- 《朔州市桑干河流域生态修复与保护条例》
朔州市人民代表大会常务委员会 · 索引公布日 2023-04-07，施行日 2023-05-01
https://flk.npc.gov.cn/detail?id=ff80818187c29b5001882ca856da3bc5
-/

namespace LocalLaw.«山西省».«朔州市».«朔州市桑干河流域生态修复与保护条例».Extra20

/- 原文
第二十条　桑干河流域县（市、区）人民政府参照本条例规定，建立跨区域信息共享机制、突发环境事件和重大自然灾害联动预警和应急机制等协作机制。
-/

/- 县级跨区域协作职责。桑干河流域县市区政府建立跨区域信息共享及突发环境事件与重大自然灾害联动预警应急机制 -/
def basinCrossAreaCooperation (basinCountyGovernment informationSharing jointWarning jointEmergencyResponse : Bool) : Bool :=
  basinCountyGovernment && informationSharing && jointWarning && jointEmergencyResponse

theorem basinCrossAreaCooperationBoundary :
    basinCrossAreaCooperation true true true true = true ∧ basinCrossAreaCooperation true true true false = false := by decide

example : basinCrossAreaCooperation true true true true = true := by decide
example : basinCrossAreaCooperation true true true false = false := by decide

end LocalLaw.«山西省».«朔州市».«朔州市桑干河流域生态修复与保护条例».Extra20
