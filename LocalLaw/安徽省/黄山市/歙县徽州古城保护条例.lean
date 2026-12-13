import Std

/- 《歙县徽州古城保护条例》
黄山市人民代表大会常务委员会 · 施行日 2016-11-21
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127d9196117fb
-/

namespace LocalLaw.«安徽省».«黄山市».«歙县徽州古城保护条例»

/- 原文
第十九条　徽州古城保护范围内，不符合保护规划以及修建性详细规划的建筑和设施，应当按照规划的要求逐步改造或者拆除。
-/

/- 保护范围内建筑和设施的逐步改造或拆除。对不符合保护规划以及修建性详细规划的建筑和设施，按规划要求逐步改造或拆除。 -/
def gradualAlterationOrRemoval (inProtectionArea failsPlanningRequirements : Bool) : Bool :=
  inProtectionArea && failsPlanningRequirements

theorem requiresGradualAlterationOrRemoval (inProtectionArea failsPlanningRequirements : Bool)
    (area : inProtectionArea = true) (noncompliant : failsPlanningRequirements = true) :
    gradualAlterationOrRemoval inProtectionArea failsPlanningRequirements = true := by
  simp [gradualAlterationOrRemoval, area, noncompliant]

example : gradualAlterationOrRemoval true true = true := by decide
example : gradualAlterationOrRemoval false true = false := by decide

/- 原文
第二十六条　徽州古城核心保护区内的中和街、斗山街、大北街、小北街、打箍井街、渔梁街为机动车禁行区域，公安、消防、救护、抢险等特殊车辆除外，其他机动车未经批准不得通行。电动车、自行车、人力三轮车等非机动车在限定时间不得骑行。
经批准的机动车应当按限定的路线、时间、载荷通行。
-/

/- 六条街的普通机动车通行。六条指定街道内，特殊车辆除外，未经批准的机动车不得通行。 -/
def motorVehiclePassageProhibited (onListedStreet specialVehicle approved : Bool) : Bool :=
  onListedStreet && !specialVehicle && !approved

theorem unapprovedOrdinaryMotorVehicleProhibited (onListedStreet specialVehicle approved : Bool)
    (street : onListedStreet = true) (ordinary : specialVehicle = false)
    (unapproved : approved = false) :
    motorVehiclePassageProhibited onListedStreet specialVehicle approved = true := by
  simp [motorVehiclePassageProhibited, street, ordinary, unapproved]

example : motorVehiclePassageProhibited true false false = true := by decide
example : motorVehiclePassageProhibited true true false = false := by decide
example : motorVehiclePassageProhibited true false true = false := by decide

end LocalLaw.«安徽省».«黄山市».«歙县徽州古城保护条例»


/- 《歙县徽州古城保护条例》
黄山市人民代表大会常务委员会 · 施行日 2016-11-21
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127d9196117fb
-/

namespace LocalLaw.«安徽省».«黄山市».«歙县徽州古城保护条例».Extra24

/- 原文
第二十四条　徽州古城保护范围内的山体，应当做好植树造林、封山育林、森林防火、森林病虫害防治、地质灾害防治和殡葬整治等工作。
-/

/- 第二十四条植树造林、封山育林、森林防火、地质灾害防治和殡葬整治部分。徽州古城保护范围内的山体应做好所列工作 -/
def mountainWorkApplies (inProtectionArea isMountain : Bool) : Prop :=
  (inProtectionArea && isMountain) = true

structure MountainWork where
  afforestation : Prop
  forestRegenerationThroughClosure : Prop
  forestFirePrevention : Prop
  geologicDisasterPrevention : Prop
  funeralAndBurialRectification : Prop

def coveredMountainWorkDone (work : MountainWork) : Prop :=
  work.afforestation ∧ work.forestRegenerationThroughClosure ∧
  work.forestFirePrevention ∧ work.geologicDisasterPrevention ∧
  work.funeralAndBurialRectification

theorem mountainWorkIncludesForestRegeneration (work : MountainWork)
    (done : coveredMountainWorkDone work) :
    work.forestRegenerationThroughClosure := done.2.1

example : mountainWorkApplies true true := by unfold mountainWorkApplies; decide
example : ¬ mountainWorkApplies false true := by unfold mountainWorkApplies; decide
example : coveredMountainWorkDone ⟨True, True, True, True, True⟩ :=
  ⟨trivial, trivial, trivial, trivial, trivial⟩
example : ¬ coveredMountainWorkDone ⟨True, False, True, True, True⟩ :=
  fun h => h.2.1

/- 原文
第三十四条　鼓励和支持公民、法人以及其他组织依法取得历史建筑的所有权或者使用权，在符合保护规划的前提下，开展以旅游业、文化产业和传统手工业为主的经营活动。
鼓励历史建筑的所有权人或者使用权人将历史建筑对公众开放。
-/

/- 第三十四条两款。鼓励支持公民、法人及其他组织依法取得历史建筑所有权或使用权，在符合保护规划前提下开展以旅游业、文化产业和传统手工业为主的经营；鼓励权利人向公众开放历史建筑 -/
inductive HistoricBuildingOperator where
  | citizen
  | legalPerson
  | otherOrganization

structure HistoricBusiness where
  operator : HistoricBuildingOperator
  lawfullyObtainedOwnership : Bool
  lawfullyObtainedUseRight : Bool
  compliesWithProtectionPlan : Bool
  focusesOnListedIndustries : Bool

def businessEncouragedAndSupported (b : HistoricBusiness) : Prop :=
  (b.lawfullyObtainedOwnership || b.lawfullyObtainedUseRight) = true ∧
  b.compliesWithProtectionPlan = true ∧ b.focusesOnListedIndustries = true

def publicOpeningEncouraged (holdsOwnership holdsUseRight : Bool) : Prop :=
  (holdsOwnership || holdsUseRight) = true

theorem encouragedBusinessRequiresPlanCompliance (b : HistoricBusiness)
    (h : businessEncouragedAndSupported b) : b.compliesWithProtectionPlan = true :=
  h.2.1

example : businessEncouragedAndSupported ⟨.otherOrganization, false, true, true, true⟩ :=
  by unfold businessEncouragedAndSupported; decide
example : ¬ businessEncouragedAndSupported ⟨.legalPerson, true, false, false, true⟩ :=
  by unfold businessEncouragedAndSupported; decide
example : publicOpeningEncouraged false true := by unfold publicOpeningEncouraged; decide
example : ¬ publicOpeningEncouraged false false := by unfold publicOpeningEncouraged; decide

end LocalLaw.«安徽省».«黄山市».«歙县徽州古城保护条例».Extra24
