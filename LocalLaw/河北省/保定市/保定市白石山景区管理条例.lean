import Std

/- 《保定市白石山景区管理条例》
保定市人民代表大会常务委员会 · 索引公布日 2021-10-12，施行日 2022-01-01
https://flk.npc.gov.cn/detail?id=ff8081817cbadfae017ccb4102cd5467
-/

namespace LocalLaw.«河北省».«保定市».«保定市白石山景区管理条例»

/- 原文
第十三条　在白石山景区内进行下列活动，应当依照有关法律法规的规定报有关主管部门批准：
（一）设置、张贴商业广告；
（二）举办大型游乐、演艺等活动；
（三）从事影视拍摄等影响生态和景观的活动；
（四）采伐树木、采集药材和动植物标本；
（五）改变水资源、水环境自然状态的活动；
（六）其他影响生态和景观的活动。
-/

/- 第十三条景区内活动报批。在景区内开展条文所列任一类活动，须依有关法律法规报主管部门批准。 -/
def requiresScenicAreaApproval
    (inside commercialAdvertising largeEntertainment filmingAffectingEcologyOrLandscape
      harvestingOrCollecting changingWaterConditions otherEcologyOrLandscapeImpact : Bool) : Bool :=
  inside && (commercialAdvertising || largeEntertainment || filmingAffectingEcologyOrLandscape ||
    harvestingOrCollecting || changingWaterConditions || otherEcologyOrLandscapeImpact)

theorem outsideScenicAreaDoesNotTriggerApproval
    (commercialAdvertising largeEntertainment filmingAffectingEcologyOrLandscape
      harvestingOrCollecting changingWaterConditions otherEcologyOrLandscapeImpact : Bool) :
    requiresScenicAreaApproval false commercialAdvertising largeEntertainment
      filmingAffectingEcologyOrLandscape harvestingOrCollecting changingWaterConditions
      otherEcologyOrLandscapeImpact = false := by
  rfl

example : requiresScenicAreaApproval true false true false false false false = true := by decide
example : requiresScenicAreaApproval true false false false false false false = false := by decide

/- 原文
第二十条　进入白石山景区的车辆，应当服从管理，按照指定线路行驶，在规定地点停放。
-/

/- 第二十条景区车辆行驶与停放。进入景区的车辆须服从管理、沿指定线路行驶并在规定地点停放。 -/
def meetsScenicAreaVehicleRequirements
    (entered obeyedManagement usedDesignatedRoute parkedAtDesignatedPlace : Bool) : Bool :=
  !entered || (obeyedManagement && usedDesignatedRoute && parkedAtDesignatedPlace)

theorem routeComplianceStillRequiresDesignatedParking (parkedAtDesignatedPlace : Bool)
    (compliance : meetsScenicAreaVehicleRequirements true true true parkedAtDesignatedPlace = true) :
    parkedAtDesignatedPlace = true := by
  simpa [meetsScenicAreaVehicleRequirements] using compliance

example : meetsScenicAreaVehicleRequirements true true true true = true := by decide
example : meetsScenicAreaVehicleRequirements true true true false = false := by decide

end LocalLaw.«河北省».«保定市».«保定市白石山景区管理条例»


/- 《保定市白石山景区管理条例》
保定市人民代表大会常务委员会 · 索引公布日 2021-10-12，施行日 2022-01-01
https://flk.npc.gov.cn/detail?id=ff8081817cbadfae017ccb4102cd5467
-/

namespace LocalLaw.«河北省».«保定市».«保定市白石山景区管理条例».Extra12

/- 原文
第十二条　对白石山景区旅游资源应当采取下列保护措施：
（一）对地质遗迹、历史遗址、碑碣石刻以及长城等文物古迹，建立档案、划定保护范围、设立标志，并落实避雷、防火、防洪、防震、防蛀、防腐、防盗等措施；
（二）保护植被，加强绿化，维护生态平衡，落实环境保护、护林防火和病虫害防治措施；
（三）对古树名木登记造册，落实保护复壮措施；
（四）保护野生动植物及其栖息生长环境；
（五）加强对地表水和地下水的管理，防止水体污染。
-/

/- 旅游资源行政保护措施。按资源类型形成保护事项清单。文物档案、范围和标志，植被保护，古树登记和保护复壮，野生动植物与栖息地保护，地表水和地下水管理均列入。 -/
inductive TourismResource where
  | culturalSite | vegetation | notableTree | wildlife | surfaceWater | groundwater

inductive ConservationDuty where
  | archive | delimit | mark | protectSite | protectVegetation | green | ecologicalBalance
  | environmentalProtection | forestFirePrevention | pestManagement | register
  | treeConservation | protectSpecies | protectHabitat | manageWater | preventPollution
  deriving DecidableEq

def conservationDuties : TourismResource → List ConservationDuty
  | .culturalSite => [.archive, .delimit, .mark, .protectSite]
  | .vegetation => [.protectVegetation, .green, .ecologicalBalance,
      .environmentalProtection, .forestFirePrevention, .pestManagement]
  | .notableTree => [.register, .treeConservation]
  | .wildlife => [.protectSpecies, .protectHabitat]
  | .surfaceWater | .groundwater => [.manageWater, .preventPollution]

theorem notableTreesRequireBothMeasures :
    conservationDuties .notableTree = [.register, .treeConservation] := rfl

example : .protectHabitat ∈ conservationDuties .wildlife := by decide
example : .register ∉ conservationDuties .groundwater := by decide

/- 原文
第十六条　涞源白石山管理机构在景区危险区域应当设置安全防护设施和警示牌，并定期进行检测和维护，及时排除危岩险石等不安全隐患。
-/

/- 景区危险区域管理职责。涞源白石山管理机构在危险区域负有设施设置、警示、定期检测维护和及时排除隐患的职责。仅表达职责范围。 -/
inductive ScenicAreaDuty where
  | provideFacilities | postWarnings | inspectPeriodically | maintainPeriodically
  | removeHazardsPromptly
  deriving DecidableEq

def scenicManagementDuties (dangerousArea : Bool) : List ScenicAreaDuty :=
  if dangerousArea then
    [.provideFacilities, .postWarnings, .inspectPeriodically,
      .maintainPeriodically, .removeHazardsPromptly]
  else []

theorem dangerousAreaTriggersDuties :
    scenicManagementDuties true = [.provideFacilities, .postWarnings,
      .inspectPeriodically, .maintainPeriodically, .removeHazardsPromptly] := rfl

example : .postWarnings ∈ scenicManagementDuties true := by decide
example : .postWarnings ∉ scenicManagementDuties false := by decide

end LocalLaw.«河北省».«保定市».«保定市白石山景区管理条例».Extra12
