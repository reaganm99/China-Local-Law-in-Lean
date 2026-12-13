import Std

/- 《连云港市农贸市场管理条例》
连云港市人民代表大会常务委员会 · 索引公布日 2021-06-03，施行日 2021-09-01
https://flk.npc.gov.cn/detail?id=ff8081817a9a330e017a9da764c00bca
-/

namespace LocalLaw.«江苏省».«连云港市».«连云港市农贸市场管理条例»

/- 原文
第九条　农贸市场专项规划确定的农贸市场用地不得擅自调整。
确需调整的，市、县（区）人民政府商务部门应当会同自然资源和规划、市场监督管理等部门，对调整的必要性、可行性组织研究，并通过举行听证会、论证会或者其他方式，听取利害关系人的意见，按照原批准程序调整规划后，报本级人民政府批准。
-/

/- 农贸市场专项规划所确定用地的必要调整。确需调整时，商务部门应会同有关部门组织必要性和可行性研究，以听证会、论证会或其他方式听取利害关系人意见，依原批准程序调整并报本级政府批准。 -/
def marketLandAdjustmentCompliant
    (necessary jointStudy hearing consultationMeeting otherConsultation
      originalApprovalProcess approvedBySameLevelGovernment : Bool) : Bool :=
  necessary && jointStudy && (hearing || consultationMeeting || otherConsultation) &&
    originalApprovalProcess && approvedBySameLevelGovernment

theorem market_land_adjustment_allows_other_consultation (otherConsultation : Bool) :
    marketLandAdjustmentCompliant true true false false otherConsultation true true =
      otherConsultation := by
  cases otherConsultation <;> decide

example : marketLandAdjustmentCompliant true true true false false true true = true := by decide
example : marketLandAdjustmentCompliant true true true false false true false = false := by decide

/- 原文
第十七条　农贸市场开办者应当划出适当的经营区域，用于本地农民临时销售自产食用农产品。
农民在自产农产品销售区销售自产食用农产品，可以不与农贸市场开办者订立合同，但应当向开办者登记姓名、联系方式、经营的农产品种类等信息，并服从农贸市场开办者管理。
-/

/- 农民在自产农产品销售区销售自产食用农产品。农民可以免于订立合同，仍应登记姓名、联系方式、农产品种类等信息并服从市场开办者管理。 -/
def contractlessProduceSaleCompliant
    (farmer inProducerArea ownEdibleProduce nameRegistered contactRegistered
      produceTypesRegistered otherRequiredInfoRegistered followsManagement : Bool) : Bool :=
  farmer && inProducerArea && ownEdibleProduce && nameRegistered && contactRegistered &&
    produceTypesRegistered && otherRequiredInfoRegistered && followsManagement

theorem contractless_produce_sale_requires_contact (contactRegistered : Bool) :
    contractlessProduceSaleCompliant true true true true contactRegistered true true true =
      contactRegistered := by
  cases contactRegistered <;> decide

example : contractlessProduceSaleCompliant true true true true true true true true = true := by decide
example : contractlessProduceSaleCompliant true false true true true true true true = false := by decide

end LocalLaw.«江苏省».«连云港市».«连云港市农贸市场管理条例»


/- 《连云港市农贸市场管理条例》
连云港市人民代表大会常务委员会 · 索引公布日 2021-06-03，施行日 2021-09-01
https://flk.npc.gov.cn/detail?id=ff8081817a9a330e017a9da764c00bca
-/

namespace LocalLaw.«江苏省».«连云港市».«连云港市农贸市场管理条例».Extra19

/- 原文
第十九条　农贸市场所在地发生传染病疫情的，农贸市场开办者应当按照传染病防治的有关要求及时采取限制人员流动、关闭市场、封存被污染的食用农产品以及相关设施等措施，配合卫生健康等部门做好密切接触者追踪和流行病学调查等工作。
-/

/- 市场开办者承担行政响应义务的触发条件。建模市场所在地发生传染病疫情时，市场开办者应按照防治有关要求及时响应并配合主管部门。 -/
inductive MarketParty where
  | operator | other

def marketResponseDuty (localOutbreak : Bool) (party : MarketParty) : Bool :=
  match party with
  | .operator => localOutbreak
  | .other => false

theorem localOutbreakTriggersOperatorDuty {party : MarketParty}
    (h : marketResponseDuty true party = true) : party = .operator := by
  cases party <;> simp_all [marketResponseDuty]
example : marketResponseDuty true .operator = true := by decide
example : marketResponseDuty false .operator = false := by decide

end LocalLaw.«江苏省».«连云港市».«连云港市农贸市场管理条例».Extra19
