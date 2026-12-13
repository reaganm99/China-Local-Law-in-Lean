import Std

/- 《辽阳市城乡规划条例》
辽阳市人民代表大会常务委员会 · 索引公布日 2016-11-22，施行日 2016-11-22
https://flk.npc.gov.cn/detail?id=4028abcc6127779301612813c47b545c
-/

namespace LocalLaw.«辽宁省».«辽阳市».«辽阳市城乡规划条例»

/- 原文
第四十二条　有下列情形之一的，建设单位（个人）应当在限定时限内自行拆除临时建设工程并清理现场：
(1) 临时建设工程使用期限届满；
(2) 建设临时工程的事由消失；
(3) 因城乡规划管理、建设或者公共利益需要，城乡规划主管部门作出提前拆除的决定。
-/

/- 临时建设工程自行拆除和清理。使用期届满、建设事由消失或主管部门因法定需要决定提前拆除，任一情形触发义务 -/
def temporaryRemovalAndCleanupRequired
    (expired reasonEnded statutoryNeed authorityOrderedEarlyRemoval : Bool) : Bool :=
  expired || reasonEnded || (statutoryNeed && authorityOrderedEarlyRemoval)

theorem earlyRemovalDecisionTriggersDuty
    (expired reasonEnded : Bool) :
    temporaryRemovalAndCleanupRequired expired reasonEnded true true = true := by
  cases expired <;> cases reasonEnded <;> decide

example : temporaryRemovalAndCleanupRequired false false true true = true := by decide
example : temporaryRemovalAndCleanupRequired false false true false = false := by decide

/- 原文
第四十九条　在乡、村庄规划区内进行乡镇企业、乡村公共设施、公益事业以及农村村民住宅建设的，建设单位（个人）应当按照《辽宁省实施\<中华人民共和国城乡规划法\>办法》的相关规定，申请办理乡村建设规划许可证。
-/

/- 乡村建设规划许可申请。在乡、村庄规划区内进行列举的建设须按照相关规定申请乡村建设规划许可证 -/
inductive RuralProject where
  | townshipEnterprise | publicFacility | publicWelfare | villagerDwelling | other

def ruralPlanningPermitRequired (inTownshipOrVillagePlanningArea : Bool)
    (project : RuralProject) : Bool :=
  inTownshipOrVillagePlanningArea && match project with
  | .townshipEnterprise | .publicFacility | .publicWelfare | .villagerDwelling => true
  | .other => false

theorem ruralDwellingDependsOnPlanningArea (inArea : Bool) :
    ruralPlanningPermitRequired inArea .villagerDwelling = inArea := by
  cases inArea <;> decide

example : ruralPlanningPermitRequired true .publicWelfare = true := by decide
example : ruralPlanningPermitRequired false .townshipEnterprise = false := by decide

end LocalLaw.«辽宁省».«辽阳市».«辽阳市城乡规划条例»


/- 《辽阳市城乡规划条例》
辽阳市人民代表大会常务委员会 · 索引公布日 2016-11-22，施行日 2016-11-22
https://flk.npc.gov.cn/detail?id=4028abcc6127779301612813c47b545c
-/

namespace LocalLaw.«辽宁省».«辽阳市».«辽阳市城乡规划条例».Extra26

/- 原文
第二十六条　属于下列范围的建(构)筑物，可以免于申请办理建设工程规划许可证，但应当根据市容环卫标准和相关部门的要求进行建设：
(1) 不增加建筑面积、建筑总高度、建筑层数，不涉及修改外立面、建筑主体、承重结构和变更使用性质的建筑工程，但拆除重建的除外；
(2) 农用棚架、施工工棚、施工围墙；
(3) 施工用房及其他不涉及土建施工的临时性用房；
(4) 下列建筑物外部附属构筑物、构件：
1、为安装安全防护设施、竖向管道、幕墙清洁吊塔、空调等而建造的构筑物、支架；
2、用于安装、衔接市政管网设施的地下构筑物以及化粪池、污水处理池等附属设施；
3、用于安装灯光、旗杆、音像等设施的基座、建筑构件等；
4、用于安装无线电发射设施(塔、铁架、斜拉杆等)而建造的构筑物；
5、不增加建筑面积、不影响城市景观和他人物权的用于绿化种植、生长需要的构筑物；
6、体育跑道、无基础看台。\
市城乡规划主管部门应当定期根据建设领域的发展，对以上规定的免予申请办理建设工程规划许可证的范围进行调整，报经市人民政府批准后向社会公布。
-/

/- 建设工程规划许可证免办理范围及定期调整程序；节选建模，略去第四项第一目中的安全防护设施。免申请的建设仍须符合市容环卫标准和相关部门要求；调整须根据建设领域发展定期进行，经市政府批准后公布。 -/
structure UnchangedWorks where
  areaIncreases : Bool
  heightIncreases : Bool
  storiesIncrease : Bool
  facadeChanges : Bool
  mainBodyChanges : Bool
  loadBearingChanges : Bool
  useChanges : Bool
  demolitionAndRebuilding : Bool

def unchangedWorksQualify (work : UnchangedWorks) : Bool :=
  !(work.areaIncreases || work.heightIncreases || work.storiesIncrease ||
    work.facadeChanges || work.mainBodyChanges || work.loadBearingChanges ||
    work.useChanges || work.demolitionAndRebuilding)

inductive Adjunct where
  | verticalPipeMount | curtainWallCleaningMount | airConditionerMount
  | undergroundMunicipalNetworkStructure | septicTank | wastewaterTreatmentTank
  | lightingBase | flagpoleBase | audiovisualMount | radioTransmitterMount
  | planting (areaIncreases landscapeAffected propertyRightsAffected : Bool)
  | sportsTrack | bleachers (hasFoundation : Bool)

def adjunctQualifies : Adjunct → Bool
  | .planting area landscape rights => !(area || landscape || rights)
  | .bleachers hasFoundation => !hasFoundation
  | _ => true

inductive Works where
  | changesToBuilding (work : UnchangedWorks)
  | agriculturalFrame | constructionShed | constructionFence | constructionPremises
  | otherTemporaryPremises (requiresCivilWorks : Bool)
  | externalAdjunct (adjunct : Adjunct)
  | other

def qualifiesForApplicationExemption : Works → Bool
  | .changesToBuilding work => unchangedWorksQualify work
  | .otherTemporaryPremises requiresCivilWorks => !requiresCivilWorks
  | .externalAdjunct adjunct => adjunctQualifies adjunct
  | .other => false
  | _ => true

def exemptConstructionMeetsRequirements (work : Works)
    (sanitationStandards departmentRequirements : Bool) : Bool :=
  qualifiesForApplicationExemption work && sanitationStandards && departmentRequirements

def adjustmentFollowsProcedure
    (periodic reflectsDevelopment approvedBeforePublication published : Bool) : Bool :=
  periodic && reflectsDevelopment && approvedBeforePublication && published

theorem rebuildingExcludedFromUnchangedWorks (work : UnchangedWorks) :
    qualifiesForApplicationExemption
      (.changesToBuilding { work with demolitionAndRebuilding := true }) = false := by
  simp [qualifiesForApplicationExemption, unchangedWorksQualify]

example : exemptConstructionMeetsRequirements
    (.externalAdjunct (.planting false false false)) true true = true := by decide
example : qualifiesForApplicationExemption
    (.externalAdjunct (.planting false false true)) = false := by decide
example : exemptConstructionMeetsRequirements .constructionFence true false = false := by decide
example : adjustmentFollowsProcedure true true false true = false := by decide

/- 原文
第二十七条　下列市政工程可以免于单独申请办理建设工程规划许可证，但应当根据相关部门的要求进行建设：
(1) 经城乡规划主管部门审定的修建性详细规划方案或者建设工程设计方案总平面图的公园内部道路、园林小道、小桥(涵)、游园等；
(2) 道路和桥梁的整饰工程或者小区内道路；
(3) 城市交通管理设备、交通护栏等道路交通设施安装、维修、加固以及交通标志标线设置、翻新更换等不涉及道路规划红线修改变更的市政工程；
(4) 路灯、路标、路牌、路树、公交车站(亭)、自助式公用电话亭、垃圾回收箱、路边小品等道路元素。
-/

/- 市政工程单独申请建设工程规划许可证豁免。区分经审定的图件所列设施、道路整饰及小区内道路、无红线修改的道路交通类市政工程，以及道路元素；建设仍依部门要求。 -/
inductive MunicipalWork where
  | siteFeature (listedInReviewedDetailedPlan listedInReviewedDesignSitePlan : Bool)
  | roadOrBridgeRefurbishment
  | roadWithinResidentialCompound
  | roadTrafficFacilityWork (changesPlanningRedLine : Bool)
  | roadElement
  | other

def exemptSeparateApplication : MunicipalWork → Bool
  | .siteFeature detailed design => detailed || design
  | .roadTrafficFacilityWork changesRedLine => !changesRedLine
  | .other => false
  | _ => true

def meetsExemptConstructionRequirements (work : MunicipalWork)
    (meetsDepartmentRequirements : Bool) : Bool :=
  exemptSeparateApplication work && meetsDepartmentRequirements

theorem exemptionDoesNotWaiveDepartmentRequirements (work : MunicipalWork) :
    meetsExemptConstructionRequirements work false = false := by
  simp [meetsExemptConstructionRequirements]

example : exemptSeparateApplication (.siteFeature false true) = true := by decide
example : exemptSeparateApplication (.siteFeature false false) = false := by decide
example : exemptSeparateApplication (.roadTrafficFacilityWork true) = false := by decide
example : meetsExemptConstructionRequirements .roadElement true = true := by decide

/- 原文
第六十一条　违反本条例规定，应当给予处罚的其他行为，依照《中华人民共和国城乡规划法》、《辽宁省实施\<中华人民共和国城乡规划法\>办法》等相关法律、法规、规章的规定处罚。
-/

/- 应予处罚的其他违法行为之处罚依据。同时属于违反本条例的其他行为且应予处罚时，转引城乡规划法、辽宁省实施办法等相关法律法规规章。 -/
inductive PunishmentBasis where
  | applicablePlanningLawsRegulationsAndRules
  deriving DecidableEq

def punishmentBasis (violatesOrdinance otherConduct punishable : Bool) :
    Option PunishmentBasis :=
  if violatesOrdinance && otherConduct && punishable then
    some .applicablePlanningLawsRegulationsAndRules
  else
    none

theorem noReferralWithoutPunishability (violatesOrdinance otherConduct : Bool) :
    punishmentBasis violatesOrdinance otherConduct false = none := by
  simp [punishmentBasis]

example : punishmentBasis true true true =
    some .applicablePlanningLawsRegulationsAndRules := by decide
example : punishmentBasis true false true = none := by decide
example : punishmentBasis false true true = none := by decide

end LocalLaw.«辽宁省».«辽阳市».«辽阳市城乡规划条例».Extra26
