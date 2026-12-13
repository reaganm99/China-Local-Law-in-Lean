import Std

/- 《郑州市机动车维修市场管理条例》
郑州市人民代表大会常务委员会 · 索引公布日 2004-08-23
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127d8f5cb17da
-/

namespace LocalLaw.«河南省».«郑州市».«郑州市机动车维修市场管理条例»

/- 原文
第二十八条　机动车辆综合性能检测机构对其出具的检测报告的真实性、准确性、合法性负责。
-/

/- 车辆综合性能报告责任。检测机构对本机构出具报告的真实性准确性合法性负责 -/
def motorTestingAgencyReportLiability (vehicleTestingAgency reportIssuedByAgency truthfulness accuracy legality : Bool) : Bool :=
  vehicleTestingAgency && reportIssuedByAgency && (truthfulness || accuracy || legality)

theorem motorTestingAgencyReportLiabilityBoundary :
    motorTestingAgencyReportLiability true true true true true = true ∧ motorTestingAgencyReportLiability true false true true true = false := by decide

example : motorTestingAgencyReportLiability true true true true true = true := by decide
example : motorTestingAgencyReportLiability true false true true true = false := by decide

end LocalLaw.«河南省».«郑州市».«郑州市机动车维修市场管理条例»
