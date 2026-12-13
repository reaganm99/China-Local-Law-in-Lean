import Std

/- 《玉林市南流江流域水环境保护条例》
玉林市人民代表大会常务委员会 · 索引公布日 2019-10-10，施行日 2019-11-01
https://flk.npc.gov.cn/detail?id=ff8080816eb1afb8016eb6e33aeb4d9c
-/

namespace LocalLaw.«广西壮族自治区».«玉林市».«玉林市南流江流域水环境保护条例»

/- 原文
第三条　南流江流域水环境保护坚持保护优先、预防为主、防治结合、综合治理、公众参与、损害担责的原则。
-/

/- 南流江流域水环境保护的原则。以条文列出的六项原则共同纳入治理安排作为判断条件。 -/
def nanliuPrinciples (protectionPriority preventionPriority combinedPreventionAndControl
    integratedManagement publicParticipation liabilityForHarm : Bool) : Bool :=
  protectionPriority && preventionPriority && combinedPreventionAndControl &&
    integratedManagement && publicParticipation && liabilityForHarm

theorem nanliuPrinciplesRequireParticipation (protection prevention combined integrated liability : Bool) :
    nanliuPrinciples protection prevention combined integrated false liability = false := by
  simp [nanliuPrinciples]

example : nanliuPrinciples true true true true true true = true := by decide
example : nanliuPrinciples true true true true false true = false := by decide

/- 原文
第五条　市、县（市、区）人民政府有关部门在南流江流域水环境保护工作中履行下列职责：
（一）生态环境主管部门对南流江流域水环境保护实施统一监督管理。
（二）水行政主管部门负责南流江水域及其岸线的管理和保护、水生态保护等有关工作。
（三）农业农村主管部门负责南流江流域畜禽养殖监督管理、污染防治等有关工作。
（四）住房城乡建设主管部门负责南流江流域城镇污水、镇级垃圾处理设施规划建设及其运营监督管理等有关工作。
发展和改革、工业和信息化、公安、财政、自然资源、交通运输、文化和旅游、卫生健康、应急管理、市场监督管理、城市管理监督、林业等主管部门在各自职责范围内，做好水环境保护工作。
-/

/- 市、县级有关部门的职责分工。区分四个部门的明列职责及其他列明部门按各自职责保护水环境的要求。 -/
inductive ProtectionDepartment where
  | ecology | water | agriculture | housing | otherListed
  deriving DecidableEq

inductive BasinDuty where
  | unifiedSupervision | watersAndShoreline | aquaticEcology
  | livestockSupervision | livestockPollutionControl
  | municipalSewageFacilities | townWasteFacilities | ownMandate

def assignedDepartment : BasinDuty → ProtectionDepartment
  | .unifiedSupervision => .ecology
  | .watersAndShoreline | .aquaticEcology => .water
  | .livestockSupervision | .livestockPollutionControl => .agriculture
  | .municipalSewageFacilities | .townWasteFacilities => .housing
  | .ownMandate => .otherListed

theorem unifiedSupervisionAssignedToEcology :
    assignedDepartment .unifiedSupervision = .ecology := by rfl

example : assignedDepartment .townWasteFacilities = .housing := by decide
example : assignedDepartment .aquaticEcology ≠ .housing := by decide

/- 原文
第二十四条　农业农村、林业等主管部门应当在南流江流域推广使用高效、低毒、低残留农药和有机肥以及可降解农膜，指导农业、林业生产经营者科学合理使用农药、肥料、植物生长调节剂等农业投入品，推行废弃农业投入品及其包装回收利用和无害化处理。
-/

/- 南流江流域农业农村、林业等主管部门的推广、指导及回收处置职责。按主管部门身份、流域及事项判断是否有本条所列管理职责。 -/
inductive AgriculturalDuty where
  | promoteQualifiedPesticides | promoteOrganicFertilizer | promoteDegradableFilm
  | guideReasonableUse | promoteRecyclingAndSafeDisposal | other

def agriculturalDutyRequired (withinBasin competentDepartment : Bool) (duty : AgriculturalDuty) : Bool :=
  withinBasin && competentDepartment && (match duty with | .other => false | _ => true)

theorem agriculturalDutyLimitedToBasin (competent : Bool) (duty : AgriculturalDuty) :
    agriculturalDutyRequired false competent duty = false := by rfl

example : agriculturalDutyRequired true true .promoteRecyclingAndSafeDisposal = true := by decide
example : agriculturalDutyRequired true false .guideReasonableUse = false := by decide

/- 原文
第三十五条　禁止向南流江流域水体排放、倾倒工业废渣或者其他废弃物，或者在水体最高水位线以下的滩地、岸坡堆放、存贮、掩埋工业废渣或者其他废弃物。
-/

/- 南流江流域水体及最高水位线以下滩地岸坡的废弃物禁令。对工业废渣或其他废弃物，在水体内与在最高水位线以下的滩地、岸坡分列禁止活动。 -/
inductive WasteLocation where
  | waterBody | bankOrShoalBelowHighestWaterline | other

inductive WasteAction where
  | discharge | dump | pile | store | bury | other

def wasteActionProhibited (withinBasin isWaste : Bool) (location : WasteLocation)
    (action : WasteAction) : Bool :=
  withinBasin && isWaste &&
    (match location, action with
     | .waterBody, .discharge | .waterBody, .dump => true
     | .bankOrShoalBelowHighestWaterline, .pile
     | .bankOrShoalBelowHighestWaterline, .store
     | .bankOrShoalBelowHighestWaterline, .bury => true
     | _, _ => false)

theorem burialBelowHighestWaterlineProhibited :
    wasteActionProhibited true true .bankOrShoalBelowHighestWaterline .bury = true := by rfl

example : wasteActionProhibited true true .waterBody .dump = true := by decide
example : wasteActionProhibited true true .other .bury = false := by decide

/- 原文
第四十六条　本条例自2019年11月1日起施行。
- 14 -
- 15 -
-/

/- 南流江流域水环境保护条例的施行日。对有效公历日期以年月日的顺序判定自2019年11月1日起施行。 -/
def nanliuEffectiveOn (year month day : Nat) : Bool :=
  decide (year > 2019 ∨ (year = 2019 ∧ (month > 11 ∨ (month = 11 ∧ day ≥ 1))))

theorem firstDayIsEffective : nanliuEffectiveOn 2019 11 1 = true := by decide

example : nanliuEffectiveOn 2020 1 1 = true := by decide
example : nanliuEffectiveOn 2019 10 31 = false := by decide

end LocalLaw.«广西壮族自治区».«玉林市».«玉林市南流江流域水环境保护条例»
