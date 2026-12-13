import Std

/- 《乌兰察布市粉尘污染防治条例》
乌兰察布市人民代表大会常务委员会 · 索引公布日 2026-08-06，施行日 2026-08-15
https://flk.npc.gov.cn/detail?id=ff808181a1cf04ce01a21043f8920479
-/

namespace LocalLaw.«内蒙古自治区».«乌兰察布市».«乌兰察布市粉尘污染防治条例»

/- 原文
第二十二条　市人民政府会同呼和浩特市、包头市、鄂尔多斯市人民政府，建立重污染天气应急联动机制，及时通报预警和应急响应有关信息，加强区域预警联动，在重污染天气时段同步实施联合应对措施。
-/

/- 重污染天气时段的联合应对。本市政府与所列政府在重污染天气时段同步实施联合应对措施。 -/
inductive PartnerCity where
  | hohhot | baotou | ordos | other

def regionalPartner : PartnerCity → Bool
  | .hohhot | .baotou | .ordos => true
  | .other => false

def synchronizedResponseApplies (partner : PartnerCity) (heavyPollutionPeriod : Bool) : Bool :=
  regionalPartner partner && heavyPollutionPeriod

theorem jointResponseDuringHeavyPollution (partner : PartnerCity) (heavyPollutionPeriod : Bool) :
    synchronizedResponseApplies partner heavyPollutionPeriod = true ↔
      (partner = .hohhot ∨ partner = .baotou ∨ partner = .ordos) ∧ heavyPollutionPeriod = true := by
  cases partner <;> cases heavyPollutionPeriod <;>
    simp [synchronizedResponseApplies, regionalPartner]

example : synchronizedResponseApplies .ordos true = true := rfl
example : synchronizedResponseApplies .baotou false = false := rfl
example : synchronizedResponseApplies .other true = false := rfl

/- 原文
第二十四条　本市与呼和浩特市、包头市、鄂尔多斯市共同建立大气环境质量信息共享平台，实现污染源、环境空气质量监测与预报、气象观测、企业环境征信等信息的区域共享。
-/

/- 平台列举的信息共享范围。本市与三市共同建立平台，并实现本条所列信息的区域共享。 -/
inductive SharedInformation where
  | pollutionSources | airQualityMonitoringAndForecasts | meteorologicalObservations
  | corporateEnvironmentalCredit | other

def listedSharedInformation : SharedInformation → Bool
  | .pollutionSources | .airQualityMonitoringAndForecasts | .meteorologicalObservations
  | .corporateEnvironmentalCredit => true
  | .other => false

def listedPlatformSharing (partner : PartnerCity) (information : SharedInformation) : Bool :=
  regionalPartner partner && listedSharedInformation information

theorem listedRegionalInformationSharing (partner : PartnerCity) (information : SharedInformation) :
    listedPlatformSharing partner information = true ↔
      (partner = .hohhot ∨ partner = .baotou ∨ partner = .ordos) ∧
      (information = .pollutionSources ∨ information = .airQualityMonitoringAndForecasts ∨
       information = .meteorologicalObservations ∨ information = .corporateEnvironmentalCredit) := by
  cases partner <;> cases information <;>
    simp [listedPlatformSharing, regionalPartner, listedSharedInformation]

example : listedPlatformSharing .hohhot .pollutionSources = true := rfl
example : listedPlatformSharing .hohhot .other = false := rfl
example : listedPlatformSharing .other .corporateEnvironmentalCredit = false := rfl

end LocalLaw.«内蒙古自治区».«乌兰察布市».«乌兰察布市粉尘污染防治条例»


/- 《乌兰察布市粉尘污染防治条例》
乌兰察布市人民代表大会常务委员会 · 索引公布日 2026-08-06，施行日 2026-08-15
https://flk.npc.gov.cn/detail?id=ff808181a1cf04ce01a21043f8920479
-/

namespace LocalLaw.«内蒙古自治区».«乌兰察布市».«乌兰察布市粉尘污染防治条例».Extra23

/- 原文
第二十三条　本市与呼和浩特市、包头市、鄂尔多斯市共同推动区域污染防治科研合作，组织开展区域污染成因、溯源和防治政策、标准、措施等重大问题的联合研究，推动污染防治技术成果共享，加强技术交流和联合培训，提高区域污染防治水平。
-/

/- 全文。本市与所列三市开展污染防治联合研究、成果共享、技术交流及联合培训。 -/
def regionalDustCooperation23 (hohhot baotou ordos jointResearch resultSharing exchange jointTraining : Bool) : Bool := (hohhot || baotou || ordos) && (jointResearch || resultSharing || exchange || jointTraining)
theorem regionalDustCooperation23Positive : regionalDustCooperation23 false true false false true false false = true := rfl
example : regionalDustCooperation23 false true false false true false false = true := rfl
example : regionalDustCooperation23 false false false true true true true = false := rfl

end LocalLaw.«内蒙古自治区».«乌兰察布市».«乌兰察布市粉尘污染防治条例».Extra23
