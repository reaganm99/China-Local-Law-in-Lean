import Std

/- 《天津市招标投标条例》
天津市人民代表大会常务委员会 · 索引公布日 2004-11-12
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127cfff600fcd
-/

namespace LocalLaw.«天津市».«本级».«天津市招标投标条例»

/- 原文
第四十条　市重大建设项目稽察特派员对市重大建设项目的招标投标活动实施监督检查。
-/

/- 重大项目招投标监督检查。市重大项目稽察特派员对市重大项目招标投标实施监督检查 -/
def majorProjectProcurementInspection (municipalSpecialInspector municipalMajorProject tendering bidding : Bool) : Bool :=
  municipalSpecialInspector && municipalMajorProject && (tendering || bidding)

theorem majorProjectProcurementInspectionBoundary :
    majorProjectProcurementInspection true true true true = true ∧ majorProjectProcurementInspection true false true true = false := by decide

example : majorProjectProcurementInspection true true true true = true := by decide
example : majorProjectProcurementInspection true false true true = false := by decide

end LocalLaw.«天津市».«本级».«天津市招标投标条例»
