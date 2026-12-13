import Std

/- 《蚌埠市龙子湖景区条例》
蚌埠市人民代表大会常务委员会 · 索引公布日 2026-08-12，施行日 2026-08-15
https://flk.npc.gov.cn/detail?id=ff8081819ff541ea01a0853cafb23a2d
-/

namespace LocalLaw.«安徽省».«蚌埠市».«蚌埠市龙子湖景区条例»

/- 原文
第十六条　景区内的水资源、水环境，除按照规划要求整治、利用外，应当保持自然状态。禁止任何单位和个人占用、围圈、填堵水体水面。
景区内建设项目在河湖管理区域内的，或者取用龙子湖水资源的，应当经论证后，征得市水行政主管部门同意。
-/

/- 第二款。景区内建设项目位于河湖管理区域内或者取用龙子湖水资源时，应先论证，再取得市水行政主管部门同意 -/
def article16ProjectComplies
    (inScenicArea inRiverLakeZone usesLongziLakeWater : Bool)
    (assessment consent : Option Nat) : Prop :=
  (inScenicArea = true ∧ (inRiverLakeZone = true ∨ usesLongziLakeWater = true)) →
    ∃ assessmentStep consentStep : Nat,
      assessment = some assessmentStep ∧ consent = some consentStep ∧
        assessmentStep < consentStep

theorem waterUseRequiresPriorAssessment
    (inRiverLakeZone : Bool) (assessment consent : Option Nat)
    (h : article16ProjectComplies true inRiverLakeZone true assessment consent) :
    ∃ assessmentStep consentStep : Nat,
      assessment = some assessmentStep ∧ consent = some consentStep ∧
        assessmentStep < consentStep :=
  h ⟨rfl, Or.inr rfl⟩

example : article16ProjectComplies true true false (some 3) (some 4) := by
  intro _
  exact ⟨3, 4, rfl, rfl, by decide⟩

example : ¬ article16ProjectComplies true false true (some 4) (some 3) := by
  intro h
  obtain ⟨a, c, ha, hc, hOrder⟩ := waterUseRequiresPriorAssessment false _ _ h
  have ha' : 4 = a := Option.some.inj ha
  have hc' : 3 = c := Option.some.inj hc
  exact (by decide : ¬ 4 < 3) (ha' ▸ hc' ▸ hOrder)

/- 原文
第四十一条　违反本条例规定的行为，依照有关法律、法规的规定，有关部门已经予以处罚的，风景名胜区管理机构不再处罚。
-/

/- 全条。有关部门已经依照有关法律、法规处罚同一违反本条例规定的行为时，风景名胜区管理机构不得再次处罚 -/
def article41Complies
    (violatesRegulation alreadyPenalizedByRelevantDepartment priorPenaltyHasLegalBasis
      scenicAuthorityPenalizes : Bool) : Prop :=
  (violatesRegulation = true ∧ alreadyPenalizedByRelevantDepartment = true ∧
    priorPenaltyHasLegalBasis = true) →
    scenicAuthorityPenalizes = false

theorem priorLawfulPenaltyPrecludesRepeat
    (violatesRegulation alreadyPenalizedByRelevantDepartment priorPenaltyHasLegalBasis
      scenicAuthorityPenalizes : Bool)
    (h : article41Complies violatesRegulation alreadyPenalizedByRelevantDepartment
      priorPenaltyHasLegalBasis scenicAuthorityPenalizes)
    (hViolation : violatesRegulation = true)
    (hPriorPenalty : alreadyPenalizedByRelevantDepartment = true)
    (hRepeat : scenicAuthorityPenalizes = true) :
    priorPenaltyHasLegalBasis = false := by
  cases priorPenaltyHasLegalBasis with
  | false => rfl
  | true =>
    exact Bool.noConfusion (hRepeat.symm.trans (h ⟨hViolation, hPriorPenalty, rfl⟩))

example : article41Complies true true true false := by
  unfold article41Complies
  decide

example : ¬ article41Complies true true true true := by
  unfold article41Complies
  decide

end LocalLaw.«安徽省».«蚌埠市».«蚌埠市龙子湖景区条例»


/- 《蚌埠市龙子湖景区条例》
蚌埠市人民代表大会常务委员会 · 索引公布日 2026-08-12，施行日 2026-08-15
https://flk.npc.gov.cn/detail?id=ff8081819ff541ea01a0853cafb23a2d
-/

namespace LocalLaw.«安徽省».«蚌埠市».«蚌埠市龙子湖景区条例».Extra5

/- 原文
第五条　龙子湖风景名胜区管理机构（以下简称风景名胜区管理机构）具体实施龙子湖景区的保护、利用和统一管理工作。
-/

/- 景区具体实施职责。龙子湖风景名胜区管理机构负责实施景区保护、利用和统一管理 -/
inductive ScenicWork where
  | protection | use | unifiedManagement
  deriving DecidableEq

def implementsScenicWork (isManagementBody : Bool) (work : ScenicWork) : Bool :=
  match work with
  | .protection | .use | .unifiedManagement => isManagementBody

theorem managementBodyImplementsAll (work : ScenicWork) :
    implementsScenicWork true work = true := by cases work <;> rfl

example : implementsScenicWork true .unifiedManagement = true := by decide
example : implementsScenicWork false .protection = false := by decide

/- 原文
第六条　龙子湖风景名胜区规划是景区建设、保护、利用和管理的依据。
-/

/- 景区规划的适用事项。景区建设、保护、利用和管理均以龙子湖风景名胜区规划为依据 -/
inductive ScenicMatter where
  | construction | protection | use | management | unrelated
  deriving DecidableEq

def planIsBasis : ScenicMatter → Bool
  | .construction | .protection | .use | .management => true
  | .unrelated => false

theorem planGovernsConstructionAndManagement :
    planIsBasis .construction = true ∧ planIsBasis .management = true :=
  ⟨rfl, rfl⟩

example : planIsBasis .protection = true := by decide
example : planIsBasis .unrelated = false := by decide

/- 原文
第三十条　公安机关交通管理部门可以根据景区道路和车流、客流、大型群众性活动等具体情况，依法对机动车、非机动车、行人采取限制通行、禁止通行等措施。
-/

/- 景区通行措施的授权条件。公安机关交通管理部门可根据景区道路、车流、客流、大型群众性活动等具体情况，依法对机动车、非机动车和行人采取限行、禁行等措施 -/
inductive RoadUser where
  | motorVehicle | nonMotorVehicle | pedestrian
  deriving DecidableEq

inductive PassageMeasure where
  | restriction | prohibition | otherPassageMeasure
  deriving DecidableEq

def trafficMeasureAllowed (trafficPolice basedOnLocalConditions lawful : Bool)
    (_roadUser : RoadUser) (_measure : PassageMeasure) : Bool :=
  trafficPolice && basedOnLocalConditions && lawful

theorem noTrafficAuthorityWithoutLegalBasis (police conditions : Bool)
    (roadUser : RoadUser) (measure : PassageMeasure) :
    trafficMeasureAllowed police conditions false roadUser measure = false := by
  cases police <;> cases conditions <;> rfl

example : trafficMeasureAllowed true true true .pedestrian .restriction = true := by decide
example : trafficMeasureAllowed true false true .nonMotorVehicle .prohibition = false := by decide
example : trafficMeasureAllowed false true true .motorVehicle .restriction = false := by decide

end LocalLaw.«安徽省».«蚌埠市».«蚌埠市龙子湖景区条例».Extra5
