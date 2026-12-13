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
