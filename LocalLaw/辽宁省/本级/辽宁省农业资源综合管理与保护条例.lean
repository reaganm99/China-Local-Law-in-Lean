import Std

/- 《辽宁省农业资源综合管理与保护条例》
辽宁省人民代表大会常务委员会 · 国家库快照版本 4028abcc612777930161286665432530
https://flk.npc.gov.cn/detail?id=4028abcc612777930161286665432530
-/

namespace LocalLaw.«辽宁省».«本级».«辽宁省农业资源综合管理与保护条例»

/- 原文
第二条　本条例所称农业资源是指种植业、林业、畜牧业、渔业生产等可以利用的土地、水、生物及气候等农业自然资源。
-/

/- 农业自然资源定义。土地、水、生物及气候等自然资源可用于农业生产时属于定义范围 -/
inductive ListedResource where
  | land | water | organism | climate

def usableInListedProduction (crop forest livestock fishery : Bool) : Bool :=
  crop || forest || livestock || fishery

def listedResourceQualifies (_resource : ListedResource)
    (crop forest livestock fishery : Bool) : Bool :=
  usableInListedProduction crop forest livestock fishery

theorem landUsableForFisheryQualifies (crop forest livestock : Bool) :
    listedResourceQualifies .land crop forest livestock true = true := by
  cases crop <;> cases forest <;> cases livestock <;> decide

example : listedResourceQualifies .water true false false false = true := by decide
example : listedResourceQualifies .climate false false false false = false := by decide

/- 原文
第三十四条　违反本条例规定，依法应当给予行政处罚的，依照有关法律、法规的规定执行。
-/

/- 违法行为的行政处罚依据。违反本条例且依法应当处罚时依有关法律法规执行 -/
def referToApplicablePenaltyLaw (violates penaltyRequiredByLaw : Bool) : Bool :=
  violates && penaltyRequiredByLaw

theorem violationAloneDoesNotRefer (penaltyRequiredByLaw : Bool) :
    referToApplicablePenaltyLaw true penaltyRequiredByLaw = penaltyRequiredByLaw := by
  cases penaltyRequiredByLaw <;> decide

example : referToApplicablePenaltyLaw true true = true := by decide
example : referToApplicablePenaltyLaw true false = false := by decide
example : referToApplicablePenaltyLaw false true = false := by decide

end LocalLaw.«辽宁省».«本级».«辽宁省农业资源综合管理与保护条例»
