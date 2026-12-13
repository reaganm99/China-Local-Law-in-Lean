import Std

/- 《天津市城市供水用水条例》
天津市人民代表大会常务委员会 · 索引公布日 2021-07-30，施行日 2021-07-30
https://flk.npc.gov.cn/detail?id=ff8081817b149f83017b2a4633a0256a
-/

namespace LocalLaw.«天津市».«本级».«天津市城市供水用水条例»

/- 原文
第五十二条　新建、改建、扩建的城市供水管道，在投入使用或者与城市供水管网系统连接前，必须进行清洗消毒，经具有相应资质的检测机构进行水质检测合格后，方可投入使用。
-/

/- 新改扩建管道投入使用的前置条件。在投用或接通管网前完成法定准备且由有资格检测机构水质检测合格后投用 -/
def newSupplyPipeAdmission (newAlteredOrExpandedUrbanWaterPipe statutoryPreparationsComplete qualifiedTestingAgency passedWaterTest : Bool) : Bool :=
  newAlteredOrExpandedUrbanWaterPipe && statutoryPreparationsComplete && qualifiedTestingAgency && passedWaterTest

theorem newSupplyPipeAdmissionBoundary :
    newSupplyPipeAdmission true true true true = true ∧ newSupplyPipeAdmission true true true false = false := by decide

example : newSupplyPipeAdmission true true true true = true := by decide
example : newSupplyPipeAdmission true true true false = false := by decide

end LocalLaw.«天津市».«本级».«天津市城市供水用水条例»
