import Std

/- 《石家庄市城市排水管理条例》
石家庄市人民代表大会常务委员会 · 国家库快照版本 4028abcc612777930161281b1d425c32
https://flk.npc.gov.cn/detail?id=4028abcc612777930161281b1d425c32
-/

namespace LocalLaw.«河北省».«石家庄市».«石家庄市城市排水管理条例»

/- 原文
第二条　本条例适用于本市建成区和县（市、矿区）人民政府所在地城区以及市级以上开发区范围内排水的规划、建设、维护和监督管理。
前款规定以外的建制镇的城区，经上一级人民政府决定，可以参照本条例执行。
-/

/- 适用区域与参照执行。三个列明区域直接适用，其他建制镇城区须经上一级人民政府决定方可参照执行 -/
def directApplication (builtUpArea countySeatUrbanArea qualifiedDevelopmentZone : Bool) : Bool :=
  builtUpArea || countySeatUrbanArea || qualifiedDevelopmentZone

def referenceApplication (directlyCovered townUrbanArea higherGovernmentDecision : Bool) : Bool :=
  !directlyCovered && townUrbanArea && higherGovernmentDecision

theorem referenceRequiresTownUrbanArea (covered decision : Bool) :
    referenceApplication covered false decision = false := by
  cases covered <;> rfl

example : referenceApplication (directApplication false false false) true true = true := by decide
example : referenceApplication (directApplication false false true) true true = false := by decide

/- 原文
第二十七条　排水户应当按照许可的排水种类、总量、时限、排放口位置和数量、排放的污染物种类和浓度等排放污水。
-/

/- 排水许可事项的遵守。排放须符合许可载明的排水种类、总量、时限、排放口位置和数量及污染物种类和浓度 -/
def followsDischargePermit (kind volume duration outletLocation outletCount pollutantKind concentration : Bool) : Bool :=
  kind && volume && duration && outletLocation && outletCount && pollutantKind && concentration

theorem excessVolumeFailsPermitCompliance (kind duration location count pollutant concentration : Bool) :
    followsDischargePermit kind false duration location count pollutant concentration = false := by
  cases kind <;> rfl

example : followsDischargePermit true true true true true true true = true := by decide
example : followsDischargePermit true true true true false true true = false := by decide

end LocalLaw.«河北省».«石家庄市».«石家庄市城市排水管理条例»


/- 《石家庄市城市排水管理条例》
石家庄市人民代表大会常务委员会 · 国家库快照版本 4028abcc612777930161281b1d425c32
https://flk.npc.gov.cn/detail?id=4028abcc612777930161281b1d425c32
-/

namespace LocalLaw.«河北省».«石家庄市».«石家庄市城市排水管理条例».Extra37

/- 原文
第三十七条　在防护范围内，有关单位从事爆破、钻探、打桩、顶进、挖掘、取土、运输等可能影响城市公共排水设施安全活动的，应当与养护维修责任单位共同制定设施保护方案，并采取相应的安全防护措施。
-/

/- 防护范围内作业的保护方案义务。单位在防护范围内从事可能影响设施安全的活动，应同养护维修责任单位制定保护方案 -/
def drainageProtectionPlanCoordination (withinStatutoryProtectionArea activityMayAffectDrainageSafety protectionPlanAgreedWithMaintenanceParty : Bool) : Bool :=
  withinStatutoryProtectionArea && activityMayAffectDrainageSafety && protectionPlanAgreedWithMaintenanceParty

theorem drainageProtectionPlanCoordinationBoundary :
    drainageProtectionPlanCoordination true true true = true ∧ drainageProtectionPlanCoordination true true false = false := by decide

example : drainageProtectionPlanCoordination true true true = true := by decide
example : drainageProtectionPlanCoordination true true false = false := by decide

end LocalLaw.«河北省».«石家庄市».«石家庄市城市排水管理条例».Extra37
