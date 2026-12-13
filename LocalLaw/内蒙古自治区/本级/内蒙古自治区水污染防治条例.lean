import Std

/- 《内蒙古自治区水污染防治条例》
内蒙古自治区人民代表大会常务委员会 · 索引公布日 2026-07-29，施行日 2026-08-15
https://flk.npc.gov.cn/detail?id=ff8081819ff541ea01a056b1803b3f3e
-/

namespace LocalLaw.«内蒙古自治区».«本级».«内蒙古自治区水污染防治条例»

/- 原文
第二十五条　化工园区和化工项目、矿山开采区、尾矿库、危险废物处置场、垃圾填埋场等的运营、管理单位，应当采取防渗漏等措施，并建设地下水水质监测井进行监测，防止地下水污染。
加油站、采油厂等的地下油罐应当使用双层罐或者采取建造防渗池等其他有效措施，并进行防渗漏监测，防止地下水污染。
禁止利用无防渗漏措施的沟渠、坑塘等输送或者存贮含有毒有害污染物的废水、含病原体的污水和其他废弃物。
-/

/- 地下油罐防渗漏和监测。加油站、采油厂等地下油罐可使用双层罐或者其他有效措施，两种路径均须进行防渗漏监测。 -/
def tankMeasuresMet (doubleWall otherEffectiveMeasure monitoring : Bool) : Bool :=
  (doubleWall || otherEffectiveMeasure) && monitoring

theorem monitoringRequiredForEitherTankMeasure (doubleWall otherEffectiveMeasure : Bool) :
    tankMeasuresMet doubleWall otherEffectiveMeasure false = false := by
  simp [tankMeasuresMet]

example : tankMeasuresMet true false true = true := by decide
example : tankMeasuresMet false true true = true := by decide
example : tankMeasuresMet false false true = false := by decide
example : tankMeasuresMet true false false = false := by decide

/- 原文
第五十一条　从事危险化学品生产、运输、贮存、处置的企业事业单位和其他生产经营者，应当按照规定配备水污染事故应急设施。
-/

/- 水污染事故应急设施。企业事业单位和其他生产经营者从事危险化学品生产、运输、贮存或处置的，应当按照规定配备水污染事故应急设施。 -/
def emergencyFacilityDuty
    (coveredOperator production transport storage disposal : Bool) : Bool :=
  coveredOperator && (production || transport || storage || disposal)

theorem hazardousChemicalTransportTriggersDuty (production storage disposal : Bool) :
    emergencyFacilityDuty true production true storage disposal = true := by
  simp [emergencyFacilityDuty]

example : emergencyFacilityDuty true false false true false = true := by decide
example : emergencyFacilityDuty true false false false false = false := by decide
example : emergencyFacilityDuty false false true false false = false := by decide

end LocalLaw.«内蒙古自治区».«本级».«内蒙古自治区水污染防治条例»
