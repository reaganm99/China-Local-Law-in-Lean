import Std

/- 《杭州市跨境电子商务促进条例》
杭州市人民代表大会常务委员会 · 索引公布日 2017-01-13
https://flk.npc.gov.cn/detail?id=4028abcc61277793016128088e214a88
-/

namespace LocalLaw.«浙江省».«杭州市».«杭州市跨境电子商务促进条例»

/- 原文
第十八条　金融机构、非银行支付机构、第三方电子商务交易平台、外贸综合服务企业之间应当开展规范合作，为跨境电子商务交易提供在线支付结算、在线融资、在线保险等一站式金融服务。
-/

/- 第十八条列举服务。以规范合作及在线支付结算、在线融资、在线保险三类列举服务检验一站式服务 -/
def listedFinancialServices (regulatedCooperation onlineSettlement onlineFinancing onlineInsurance : Bool) : Bool :=
  regulatedCooperation && onlineSettlement && onlineFinancing && onlineInsurance

theorem financialServicesWithoutInsurance (cooperation settlement financing : Bool) :
    listedFinancialServices cooperation settlement financing false = false := by
  unfold listedFinancialServices
  simp

example : listedFinancialServices true true true true = true := by decide
example : listedFinancialServices true true false true = false := by decide

/- 原文
第十九条　杭州跨境电商综试区应当运用云计算、物联网、大数据等先进信息技术，构建互联互通的物流智能信息系统、衔接顺畅的物流仓储网络系统和优质高效的物流运营服务系统。
-/

/- 第十九条三类系统。物流信息系统须互联互通，物流仓储网络须衔接顺畅，物流运营服务须优质高效 -/
def logisticsSystems (interconnectedInformation smoothWarehousing efficientOperations : Bool) : Bool :=
  interconnectedInformation && smoothWarehousing && efficientOperations

theorem logisticsSystemsRequireInterconnection (interconnectedInformation smoothWarehousing efficientOperations : Bool)
    (h : logisticsSystems interconnectedInformation smoothWarehousing efficientOperations = true) :
    interconnectedInformation = true := by
  cases interconnectedInformation with
  | false => simp [logisticsSystems] at h
  | true => rfl

example : logisticsSystems true true true = true := by decide
example : logisticsSystems true false true = false := by decide

end LocalLaw.«浙江省».«杭州市».«杭州市跨境电子商务促进条例»


/- 《杭州市跨境电子商务促进条例》
杭州市人民代表大会常务委员会 · 索引公布日 2017-01-13
https://flk.npc.gov.cn/detail?id=4028abcc61277793016128088e214a88
-/

namespace LocalLaw.«浙江省».«杭州市».«杭州市跨境电子商务促进条例».Extra15

/- 原文
第十五条　杭州跨境电商综试区应当按照一点接入的原则，建设线上单一窗口综合服务平台，与海关、检验检疫、外汇管理、税务、商务、市场监督管理、邮政等部门进行数据交换，推进监管部门之间信息共换、监管互认、执法协助。
-/

/- 跨境电商综试区单一窗口。综试区依一点接入建设单一窗口，与部门交换数据并推动信息共享监管互认执法协助 -/
def crossBorderSingleWindowCoordination (crossBorderPilotZone singleAccessPoint onlineSingleWindow agencyDataExchange mutualRecognitionAndAssistance : Bool) : Bool :=
  crossBorderPilotZone && singleAccessPoint && onlineSingleWindow && agencyDataExchange && mutualRecognitionAndAssistance

theorem crossBorderSingleWindowCoordinationBoundary :
    crossBorderSingleWindowCoordination true true true true true = true ∧ crossBorderSingleWindowCoordination true true true true false = false := by decide

example : crossBorderSingleWindowCoordination true true true true true = true := by decide
example : crossBorderSingleWindowCoordination true true true true false = false := by decide

end LocalLaw.«浙江省».«杭州市».«杭州市跨境电子商务促进条例».Extra15
