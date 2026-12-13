import Std

/- 《安阳市大气污染防治条例》
安阳市人民代表大会常务委员会 · 索引公布日 2026-08-12，施行日 2026-08-15
https://flk.npc.gov.cn/detail?id=ff8081819ff54ab801a08e0096076118
-/

namespace LocalLaw.«河南省».«安阳市».«安阳市大气污染防治条例»

/- 原文
第二十三条　化工、制药、生物发酵、饲料加工等向大气排放恶臭污染物的排污单位以及垃圾处理厂、污水处理厂、城区垃圾中转站，应当按照规定设置合理的防护距离，安装净化装置或者采取其他措施，有效防止恶臭污染物排放。
-/

/- 相关排污单位和处理设施防止恶臭污染物排放的义务。适用主体包括向大气排放恶臭污染物的排污单位和原文列举的三类设施。防护距离与有效防排放均为必要条件，净化装置与其他措施为可选路径。 -/
inductive OdorSource where
  | dischargingOperator
  | wasteTreatmentPlant
  | wastewaterTreatmentPlant
  | urbanWasteTransferStation
  | other

def coveredOdorSource : OdorSource → Bool
  | .dischargingOperator | .wasteTreatmentPlant | .wastewaterTreatmentPlant
  | .urbanWasteTransferStation => true
  | .other => false

def meetsOdorPreventionRequirements
    (source : OdorSource) (distanceConforms hasPurifier hasOtherMeasure effective : Bool) : Bool :=
  !coveredOdorSource source || (distanceConforms && (hasPurifier || hasOtherMeasure) && effective)

theorem ineffectiveOdorPreventionFails (source : OdorSource)
    (covered : coveredOdorSource source = true) :
    meetsOdorPreventionRequirements source true true false false = false := by
  simp [meetsOdorPreventionRequirements, covered]

example : meetsOdorPreventionRequirements .wastewaterTreatmentPlant true false true true = true := rfl
example : meetsOdorPreventionRequirements .urbanWasteTransferStation false true false true = false := rfl

end LocalLaw.«河南省».«安阳市».«安阳市大气污染防治条例»
