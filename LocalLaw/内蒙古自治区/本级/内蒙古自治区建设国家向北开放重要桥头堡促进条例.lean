import Std

/- 《内蒙古自治区建设国家向北开放重要桥头堡促进条例》
内蒙古自治区人民代表大会常务委员会 · 索引公布日 2023-07-31，施行日 2023-09-01
https://flk.npc.gov.cn/detail?id=ff80818189b5c3300189fce984a92860
-/

namespace LocalLaw.«内蒙古自治区».«本级».«内蒙古自治区建设国家向北开放重要桥头堡促进条例»

/- 原文
第十七条　自治区人民政府、口岸所在地盟行政公署和设区的市人民政府及交通运输、发展改革、铁路、通信等部门和单位应当以跨境通道和口岸建设为重点，对接口岸集疏运设施网络，提升口岸集疏运能力。
-/

/- 口岸集疏运建设。分别核对建设重点是否落在跨境通道与口岸，以及是否实际对接集疏运网络。 -/
def portTransportCheck (crossBorderPriority portPriority networkConnected : Bool) : Bool :=
  crossBorderPriority && portPriority && networkConnected

theorem portPriorityWithoutNetworkFails (crossBorderPriority portPriority : Bool) :
    portTransportCheck crossBorderPriority portPriority false = false := by
  cases crossBorderPriority <;> cases portPriority <;> rfl

example : portTransportCheck true true true = true := rfl
example : portTransportCheck true false true = false := rfl

/- 原文
第二十九条　自治区人民政府、口岸所在地盟行政公署和设区的市人民政府及相关部门应当创新发展口岸边民互市贸易区，扩大边民互市贸易进口商品范围和规模，推进边民互市进口商品落地加工，引导互市贸易向加工、投资、贸易一体化方向发展。
-/

/- 边民互市贸易的扩大与加工。分别核对进口商品范围和规模的扩大，以及落地加工与加工、投资、贸易一体化引导。 -/
def borderTradeDevelopmentCheck (rangeExpanded scaleExpanded localProcessing integrationGuided : Bool) :
    Bool :=
  rangeExpanded && scaleExpanded && localProcessing && integrationGuided

theorem expandedTradeWithoutProcessingFails (integrationGuided : Bool) :
    borderTradeDevelopmentCheck true true false integrationGuided = false := by
  cases integrationGuided <;> rfl

example : borderTradeDevelopmentCheck true true true true = true := rfl
example : borderTradeDevelopmentCheck false true true true = false := rfl

end LocalLaw.«内蒙古自治区».«本级».«内蒙古自治区建设国家向北开放重要桥头堡促进条例»
