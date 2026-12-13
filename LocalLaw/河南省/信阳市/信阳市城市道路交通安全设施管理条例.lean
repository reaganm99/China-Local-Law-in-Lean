import Std

/- 《信阳市城市道路交通安全设施管理条例》
信阳市人民代表大会常务委员会 · 索引公布日 2018-10-31，施行日 2019-01-01
https://flk.npc.gov.cn/detail?id=2c90e5b967fb05d301680bf7698b003b
-/

namespace LocalLaw.«河南省».«信阳市».«信阳市城市道路交通安全设施管理条例»

/- 原文
第十一条　城市道路交通安全设施未经竣工验收或者竣工验收不合格的道路，不得交付使用。
-/

/- 第十一条的道路交付使用门槛。城市道路交通安全设施未经竣工验收或者竣工验收不合格的道路不得交付使用。 -/
def roadHandoverProhibited (inspected : Bool) (passed : Bool) : Bool :=
  !inspected || !passed

theorem failedInspectionBarsHandover (inspected : Bool) (passed : Bool)
    (h : passed = false) : roadHandoverProhibited inspected passed = true := by
  simp [roadHandoverProhibited, h]

example : roadHandoverProhibited true false = true := by decide
example : roadHandoverProhibited true true = false := by decide

/- 原文
第十四条　公安机关交通管理部门或者相关主管部门应当根据城市道路的实际状况、公众需求以及通行需要，及时调整交通安全设施。
调整社会公众关注路段的交通安全设施，应当科学论证，充分听取社会公众的意见和建议。
-/

/- 第十四条第二款的设施调整程序。调整社会公众关注路段的交通安全设施时，应当科学论证并充分听取社会公众的意见和建议。 -/
def roadAdjustmentProcedureComplies (adjustment : Bool) (publicConcern : Bool) (scientificallyAssessed : Bool) (heardPublic : Bool) : Bool :=
  !(adjustment && publicConcern) || (scientificallyAssessed && heardPublic)

theorem publicConcernNeedsPublicInput (adjustment : Bool) (publicConcern : Bool) (scientificallyAssessed : Bool) (heardPublic : Bool)
    (ha : adjustment = true) (hc : publicConcern = true) (hh : heardPublic = false) : roadAdjustmentProcedureComplies adjustment publicConcern scientificallyAssessed heardPublic = false := by
  simp [roadAdjustmentProcedureComplies, ha, hc, hh]

example : roadAdjustmentProcedureComplies true true true true = true := by decide
example : roadAdjustmentProcedureComplies true true true false = false := by decide

end LocalLaw.«河南省».«信阳市».«信阳市城市道路交通安全设施管理条例»


/- 《信阳市城市道路交通安全设施管理条例》
信阳市人民代表大会常务委员会 · 索引公布日 2018-10-31，施行日 2019-01-01
https://flk.npc.gov.cn/detail?id=2c90e5b967fb05d301680bf7698b003b
-/

namespace LocalLaw.«河南省».«信阳市».«信阳市城市道路交通安全设施管理条例».Extra3

/- 原文
第三条　本条例所称城市道路交通安全设施，包括交通标志、标线、信号灯、隔离护栏、指挥岗亭、道路交通技术监控、交通通信系统、交通宣传设施、道路安全防护设施以及其他与城市道路交通安全相配套的设施。
-/

/- 第三条全条，城市道路交通安全设施的列举及兜底范围。明确列举的设施属于条文定义，其他设施须与城市道路交通安全相配套 -/
inductive RoadFacility where
  | sign | marking | signal | barrier | directionBooth | technicalMonitoring
  | communications | publicEducation | roadProtection
  | other (supportsUrbanRoadTrafficSafety : Bool)

def isUrbanRoadTrafficSafetyFacility : RoadFacility → Bool
  | .other supportsUrbanRoadTrafficSafety => supportsUrbanRoadTrafficSafety
  | _ => true

theorem markingAndOtherFacilityScope (supports : Bool) :
    isUrbanRoadTrafficSafetyFacility .marking = true ∧
      isUrbanRoadTrafficSafetyFacility (.other supports) = supports :=
  ⟨rfl, rfl⟩

example : isUrbanRoadTrafficSafetyFacility (.other true) = true := rfl
example : isUrbanRoadTrafficSafetyFacility (.other false) = false := rfl

end LocalLaw.«河南省».«信阳市».«信阳市城市道路交通安全设施管理条例».Extra3
