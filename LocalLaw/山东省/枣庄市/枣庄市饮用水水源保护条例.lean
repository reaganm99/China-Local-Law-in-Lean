import Std

/- 《枣庄市饮用水水源保护条例》
枣庄市人民代表大会常务委员会 · 索引公布日 2018-12-04，施行日 2019-03-01
https://flk.npc.gov.cn/detail?id=2c90e5ba681ce0d401685fe70be6129a
-/

namespace LocalLaw.«山东省».«枣庄市».«枣庄市饮用水水源保护条例»

/- 原文
第二十三条　饮用水水源保护实行政府行政首长负责制和饮用水安全责任追究制。
-/

/- 饮用水水源保护责任制度。同时实行政府行政首长负责制和饮用水安全责任追究制 -/
def waterSourceAccountabilityMet (chiefResponsibility waterSafetyAccountability : Bool) : Bool :=
  chiefResponsibility && waterSafetyAccountability

theorem chiefAccountabilityAloneInsufficient :
    waterSourceAccountabilityMet true false = false := by decide

example : waterSourceAccountabilityMet true true = true := by decide
example : waterSourceAccountabilityMet false true = false := by decide

/- 原文
第三十一条　公安机关应当在饮用水水源保护区内划定危险化学品运输车辆限制通行的区域，会同住房城乡建设、交通运输等部门科学设置限行和限速标志；加强对饮用水水源保护区内危险化学品、危险废物等运输车辆的道路交通安全管理工作。
-/

/- 饮用水水源保护区的道路交通管理职责。公安机关负责划定限制通行区域并加强危险品运输车辆道路交通安全管理，同时会同有关部门设置限行标志和限速标志 -/
def protectedZoneTrafficDutiesMet
    (areaDesignated restrictionSignsSetJointly speedSignsSetJointly safetyManagementStrengthened :
      Bool) : Bool :=
  areaDesignated && restrictionSignsSetJointly && speedSignsSetJointly &&
    safetyManagementStrengthened

theorem speedSignCoordinationRequired :
    protectedZoneTrafficDutiesMet true true false true = false := by decide

example : protectedZoneTrafficDutiesMet true true true true = true := by decide
example : protectedZoneTrafficDutiesMet false true true true = false := by decide

/- 原文
第三十二条　交通运输部门对穿越饮用水水源保护区内的公路、桥梁以及其他可能威胁饮用水水源安全的交通设施，应当监督建设单位或者管理单位设置独立的污染物收集、排放、处理系统或者隔离防护设施。
-/

/- 穿越饮用水水源保护区交通设施的监督。区内穿越公路、桥梁和其他可能威胁水源安全的交通设施属于监督对象，交通运输部门监督建设单位或管理单位设置独立污染物收集排放处理系统或隔离防护设施 -/
inductive TransportFacility where
  | highway | bridge | other

def waterProtectionOversightRequired
    (facility : TransportFacility) (crossesZone threatensWaterSource : Bool) : Bool :=
  crossesZone && (match facility with
    | .highway | .bridge => true
    | .other => threatensWaterSource)

def waterProtectionOversightMet
    (facility : TransportFacility)
    (crossesZone threatensWaterSource constructionUnitSupervised managementUnitSupervised
      independentCollectionDischargeTreatment isolationProtection : Bool) : Bool :=
  !waterProtectionOversightRequired facility crossesZone threatensWaterSource ||
    ((constructionUnitSupervised || managementUnitSupervised) &&
      (independentCollectionDischargeTreatment || isolationProtection))

theorem crossingBridgeMayUseIsolation :
    waterProtectionOversightRequired .bridge true false = true ∧
      waterProtectionOversightMet .bridge true false false true false true = true := by decide

example : waterProtectionOversightMet .highway true false true false true false = true := by decide
example : waterProtectionOversightMet .other true true true false false false = false := by decide

/- 原文
第四十五条　枣庄高新区管委会参照区（市）人民政府做好辖区内饮用水水源保护工作。
-/

/- 枣庄高新区管委会辖区责任。枣庄高新区管委会参照区（市）人民政府开展本辖区的饮用水水源保护 -/
inductive ReferenceProtectionRole where
  | highTechZoneCommittee | districtOrCityGovernment | other

def analogousProtectionDutyApplies (role : ReferenceProtectionRole) (withinJurisdiction : Bool) :
    Bool :=
  match role with
  | .highTechZoneCommittee => withinJurisdiction
  | .districtOrCityGovernment | .other => false

theorem highTechZoneDutyLimitedToJurisdiction (withinJurisdiction : Bool) :
    analogousProtectionDutyApplies .highTechZoneCommittee withinJurisdiction = true ↔
      withinJurisdiction = true := by
  cases withinJurisdiction <;> decide

example : analogousProtectionDutyApplies .highTechZoneCommittee true = true := by decide
example : analogousProtectionDutyApplies .highTechZoneCommittee false = false := by decide

end LocalLaw.«山东省».«枣庄市».«枣庄市饮用水水源保护条例»
