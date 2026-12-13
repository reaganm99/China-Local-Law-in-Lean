import Std

/- 《百色市芒果产业发展条例》
百色市人民代表大会 · 索引公布日 2024-04-08，施行日 2024-05-01
https://flk.npc.gov.cn/detail?id=ff8081818f19d70e018f5ce76d0941ad
-/

namespace LocalLaw.«广西壮族自治区».«百色市».«百色市芒果产业发展条例»

/- 原文
第十三条　市、县（市、区）人民政府农业农村主管部门应当加强芒果病虫害防控体系建设，开展病虫害预测预报和统防统治工作。
芒果生产者发现芒果新型病虫害或者疑似检疫性病虫害时，应当及时向所在地县（市、区）人民政府农业农村主管部门或者乡镇人民政府、街道办事处报告。
-/

/- 发现后的行政报告。仅编码发现后的及时报告和可选属地受理机关。 -/
inductive ReportOffice where
  | countyAgriculture | township | street | other
  deriving DecidableEq

def fitsReportDuty (discovery isLocal timely : Bool) (office : ReportOffice) : Bool :=
  !discovery || (isLocal && timely && decide (office ≠ .other))

theorem timelyStreetReportQualifies :
    fitsReportDuty true true true .street = true := by decide

example : fitsReportDuty true true false .countyAgriculture = false := by decide
example : fitsReportDuty true false true .township = false := by decide
example : fitsReportDuty true true true .township = true := by decide

end LocalLaw.«广西壮族自治区».«百色市».«百色市芒果产业发展条例»
