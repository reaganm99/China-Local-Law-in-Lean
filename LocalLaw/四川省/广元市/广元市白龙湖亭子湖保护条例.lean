import Std

/- 《广元市白龙湖亭子湖保护条例》
广元市人民代表大会常务委员会 · 索引公布日 2026-07-30，施行日 2026-08-15
https://flk.npc.gov.cn/detail?id=ff8081819ff54ab801a0427203e753e3
-/

namespace LocalLaw.«四川省».«广元市».«广元市白龙湖亭子湖保护条例»

/- 原文
第三条　按照功能和保护要求，湖区保护范围划分为一般保护区和核心保护区。
白龙湖的保护范围是指白龙湖风景名胜区总体规划范围，核心保护区是指白龙湖风景名胜区总体规划划定的核心景区，一般保护区是指白龙湖风景名胜区总体规划划定的除核心景区外的区域。
亭子湖一般保护区和核心保护区由亭子湖总体规划划定。
湖区保护范围由管理机构在湖区显著位置设置界桩、标识标牌。
-/

/- 湖区保护区划。白龙湖按风景名胜区总体规划区分核心景区及其余保护范围，亭子湖按其总体规划划定两区 -/
inductive LakeProtectionZone where
  | core | general
  deriving DecidableEq

inductive LakePlanningStatus where
  | bailong (inPlan coreScenic : Bool)
  | tingzi (designation : Option LakeProtectionZone)

def lakeProtectionZone : LakePlanningStatus → Option LakeProtectionZone
  | .bailong inPlan coreScenic =>
      if inPlan then some (if coreScenic then .core else .general) else none
  | .tingzi designation => designation

theorem bailongOutsideCoreWithinPlanIsGeneral :
    lakeProtectionZone (.bailong true false) = some .general := rfl

example : lakeProtectionZone (.bailong false false) = none := rfl
example : lakeProtectionZone (.tingzi (some .core)) = some .core := rfl

/- 原文
第七条　建立跨湖区行政区域联动协调机制和联席会议制度，协调解决湖区规划、建设、保护、利用和管理中的重大事项。
-/

/- 跨湖区行政协调。以联动协调机制和联席会议制度协调处理湖区重大规划、建设、保护、利用和管理事项 -/
inductive LakeCoordinationMatter where
  | planning | construction | protection | use | management | other

def lakeJointCoordination (matter : LakeCoordinationMatter) (major : Bool) : Bool :=
  major && (match matter with
    | .other => false
    | _ => true)

theorem majorLakeUseFallsWithinCoordination : lakeJointCoordination .use true = true := rfl
example : lakeJointCoordination .planning true = true := rfl
example : lakeJointCoordination .planning false = false := rfl

/- 原文
第二十三条　在湖区水域从事渔业捕捞的，应当依法申请办理渔业捕捞许可证，缴纳渔业资源增殖保护费，按照核准的作业类型、场所、时限和渔具规格、数量进行捕捞作业。
湖区渔业增殖放流应当经市渔业主管部门批准，放流苗种应当依法检验检疫合格。
-/

/- 捕捞许可证和保护费。在湖区水域捕捞同时适用渔业捕捞许可与缴纳渔业资源增殖保护费的要求 -/
def lakeFishingDocumentsSatisfied (lakeWaters hasLicense feePaid : Bool) : Bool :=
  !lakeWaters || (hasLicense && feePaid)

theorem fishingLicenseDoesNotReplaceFee :
    lakeFishingDocumentsSatisfied true true false = false := rfl

example : lakeFishingDocumentsSatisfied true true true = true := rfl
example : lakeFishingDocumentsSatisfied true false true = false := rfl

/- 原文
第三十条　湖区内禁止修建储存或者输送爆炸性、易燃性、放射性、毒害性、腐蚀性危险物品的设施，或者其他破坏景观、污染环境、妨碍游览和危害生态、公共安全的建筑物、构筑物。
湖区核心保护区范围内，不得建设宾馆、招待所、培训中心、疗养院以及与湖区生态环境、资源保护无关的其他建筑物、构筑物。
-/

/- 核心保护区建设限制。核心保护区禁止建设宾馆、招待所、培训中心、疗养院及其他与湖区生态环境、资源保护无关的建筑物和构筑物 -/
inductive LakeBuildingUse where
  | hotel | guesthouse | trainingCenter | sanatorium | other (relatedToProtection : Bool)

def coreLakeBuildingBarred (inCore : Bool) (building : LakeBuildingUse) : Bool :=
  inCore && (match building with
    | .other related => !related
    | _ => true)

theorem trainingCenterBarredInCoreZone : coreLakeBuildingBarred true .trainingCenter = true := rfl
example : coreLakeBuildingBarred true (.other false) = true := rfl
example : coreLakeBuildingBarred false .hotel = false := rfl

/- 原文
第三十三条　湖区禁止从事下列破坏资源的行为：
（一）设置矿业权，在白龙湖湖区设置河道采砂权；
（二）填湖、围湖造田、造地等缩小水面的行为；
（三）开山、采石、开荒、开矿等；
（四）修坟立碑；
（五）采伐、毁坏古树名木，无证采伐林木；
（六）在禁火区域内吸烟、生火、焚香、燃放烟花爆竹；
（七）在森林防火期内携带火种、易燃易爆物品进入森林防火区；
（八）猎捕、伤害各类野生动物；
（九）无证捕捞，炸鱼、毒鱼、电鱼、使用禁用的渔具、捕捞方法和小于最小网目尺寸的网具捕捞鱼类及其他水生动物；
（十）向水体放生不符合生态要求的杂交种、选育种、外来种及其他水生生物物种；
（十一）在湖面采用网箱高密度养殖和投放饲料、肥料、药物等肥水养殖方式养殖鱼类及其他水生生物；
（十二）破坏文物等文化遗产资源；
（十三）法律法规规定的其他破坏生态环境和资源的行为。
-/

/- 湖区文化遗产及矿业水面限制。湖区禁止破坏文化遗产、设置矿业权及缩小湖面，白龙湖另列设置河道采砂权 -/
inductive LakeName where
  | bailong | tingzi

inductive LakeResourceAct where
  | establishMiningRight | establishRiverSandRight | shrinkWaterSurface | damageCulturalHeritage

def lakeResourceActBarred (lake : LakeName) : LakeResourceAct → Bool
  | .establishRiverSandRight =>
      match lake with
      | .bailong => true
      | .tingzi => false
  | _ => true

theorem culturalHeritageBanCoversTingzi : lakeResourceActBarred .tingzi .damageCulturalHeritage = true := rfl
example : lakeResourceActBarred .bailong .establishRiverSandRight = true := rfl
example : lakeResourceActBarred .tingzi .establishRiverSandRight = false := rfl

/- 原文
第三十六条　履行生态环境和资源保护监督管理职责的工作人员滥用职权、玩忽职守、徇私舞弊的，依法予以处理。
-/

/- 湖区保护监督管理人员责任。履行生态环境和资源保护监督管理职责的人员滥用职权、玩忽职守或徇私舞弊的依法处理 -/
def lakeStaffHandling (hasOversightDuty abuse neglect misconduct : Bool) : Bool :=
  hasOversightDuty && (abuse || neglect || misconduct)

theorem neglectSufficesForHandling (abuse misconduct : Bool) :
    lakeStaffHandling true abuse true misconduct = true := by
  cases abuse <;> rfl

example : lakeStaffHandling true false false true = true := rfl
example : lakeStaffHandling false true false false = false := rfl

/- 原文
第四十一条　在亭子湖湖区违反本条例其他规定的，由湖区（风景名胜区）管理机构参照《四川省风景名胜区条例》的规定处罚。
-/

/- 亭子湖其他违规的处罚机关。亭子湖湖区违反条例其他规定，由湖区或风景名胜区管理机构参照省风景名胜区条例处罚 -/
inductive LakePenaltyAuthority where
  | lakeScenicAreaManagement
  deriving DecidableEq

def tingziResidualPenaltyAuthority (inTingziLake otherProvisionViolated : Bool) :
    Option LakePenaltyAuthority :=
  if inTingziLake && otherProvisionViolated then some .lakeScenicAreaManagement else none

theorem tingziResidualViolationsGoToLakeManagement :
    tingziResidualPenaltyAuthority true true = some .lakeScenicAreaManagement := rfl

example : tingziResidualPenaltyAuthority true false = none := rfl
example : tingziResidualPenaltyAuthority false true = none := rfl

/- 原文
第四十三条　本条例自2018年9月1日起施行。
-/

/- 说明：原文施行日。本条书载施行起点为2018年9月1日，日期以年月日顺序编码比较 -/
def reachesOriginalCommencement (calendarDate : Nat) : Bool :=
  decide (20180901 ≤ calendarDate)

theorem originalCommencementBoundary :
    reachesOriginalCommencement 20180901 = true ∧ reachesOriginalCommencement 20180831 = false := by
  decide

example : reachesOriginalCommencement 20180902 = true := rfl
example : reachesOriginalCommencement 20180831 = false := rfl

end LocalLaw.«四川省».«广元市».«广元市白龙湖亭子湖保护条例»
