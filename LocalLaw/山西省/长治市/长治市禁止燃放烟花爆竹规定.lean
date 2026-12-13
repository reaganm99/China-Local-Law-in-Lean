import Std

/- 《长治市禁止燃放烟花爆竹规定》
长治市人民代表大会常务委员会 · 索引公布日 2019-01-31，施行日 2019-07-01
https://flk.npc.gov.cn/detail?id=ff8080817321d556017345d1359a1752
-/

namespace LocalLaw.«山西省».«长治市».«长治市禁止燃放烟花爆竹规定»

/- 原文
第五条　各级人民政府负责本行政区域内禁止燃放烟花爆竹的工作。
公安机关负责烟花爆竹的公共安全管理，是禁止燃放烟花爆竹工作的主管部门，具体组织实施本规定。
应急管理、生态环境、市场监督管理、交通运输等部门按照法定职责，做好烟花爆竹安全管理相关工作。
城市管理、市容环境卫生、供销等单位和街道办事处、居民委员会、村民委员会以及物业服务企业，应当按照各自职责，配合相关部门做好禁止燃放烟花爆竹有关工作。
-/

/- 第一款。各级人民政府对本行政区域内的相关工作负有职责 -/
def localGovernmentDuty (peopleGovernment withinJurisdiction : Bool) : Prop :=
  peopleGovernment = true ∧ withinJurisdiction = true

theorem localGovernmentDuty_conditions (peopleGovernment withinJurisdiction : Bool)
    (duty : localGovernmentDuty peopleGovernment withinJurisdiction) :
    peopleGovernment = true ∧ withinJurisdiction = true :=
  ⟨duty.1, duty.2⟩

example : localGovernmentDuty true true := by unfold localGovernmentDuty; decide
example : ¬ localGovernmentDuty true false := by unfold localGovernmentDuty; decide

/- 原文
第八条　各级人民政府及其有关部门，街道办事处、居民委员会、村民委员会，社会团体，学校、医院等企业事业单位和其他组织，应当开展禁止燃放烟花爆竹的宣传教育活动。
未成年人的监护人应当对未成年人进行禁止燃放烟花爆竹的教育，制止未成年人在禁止燃放烟花爆竹的区域燃放烟花爆竹。
-/

/- 第二款教育义务。监护人对其监护的未成年人负有相关教育义务 -/
def guardianEducationDuty (isGuardian isMinor : Bool) : Prop :=
  isGuardian = true ∧ isMinor = true

theorem guardianEducation_required (isGuardian isMinor : Bool)
    (guardian : isGuardian = true) (minor : isMinor = true) :
    guardianEducationDuty isGuardian isMinor :=
  ⟨guardian, minor⟩

example : guardianEducationDuty true true := by unfold guardianEducationDuty; decide
example : ¬ guardianEducationDuty false true := by unfold guardianEducationDuty; decide

end LocalLaw.«山西省».«长治市».«长治市禁止燃放烟花爆竹规定»


/- 《长治市禁止燃放烟花爆竹规定》
长治市人民代表大会常务委员会 · 索引公布日 2019-01-31，施行日 2019-07-01
https://flk.npc.gov.cn/detail?id=ff8080817321d556017345d1359a1752
-/

namespace LocalLaw.«山西省».«长治市».«长治市禁止燃放烟花爆竹规定».Extra2

/- 原文
第二条　本规定所称烟花爆竹，是指烟花爆竹制品和用于生产烟花爆竹的民用黑火药、烟火药、引火线等物品。
-/

/- 定义范围。成品及所列生产用物品纳入，其他生产用物品须先认定属于同类 -/
inductive FireworkCategory where
  | finishedProduct | civilianBlackPowder | pyrotechnicComposition | fuse
  | analogousProductionMaterial | unrelated
  deriving DecidableEq

def coveredFirework : FireworkCategory → Bool
  | .unrelated => false
  | _ => true

theorem analogousProductionMaterialIncluded :
    coveredFirework .analogousProductionMaterial = true := rfl

example : coveredFirework .finishedProduct = true := rfl
example : coveredFirework .unrelated = false := rfl

/- 原文
第四条　在本规定第三条以外的下列地点，禁止燃放烟花爆竹：
（一）文物保护单位；
（二）车站、码头、飞机场等交通枢纽以及铁路线路安全保护区内；
（三）易燃易爆物品生产、储存单位；
（四）幼儿园、学校、养老机构、医疗机构；
（五）输变电设施安全保护区内；
（六）山林、草原等重点防火区；
（七）市、县（区）人民政府规定的禁止燃放烟花爆竹的其他地点。
-/

/- 第三条以外地点的禁放规则。七类地点属于第四条的禁放范围，其余地点不由第四条单独认定 -/
inductive SiteCategory where
  | culturalRelicProtectionUnit | transportHubOrRailwayProtectionZone
  | flammableOrExplosiveProductionOrStorageUnit
  | kindergartenSchoolElderCareOrMedicalInstitution
  | transmissionOrTransformationProtectionZone | keyFirePreventionArea
  | cityOrCountyLevelGovernmentDesignation
  deriving DecidableEq

def prohibitedByArt4 (withinArt3 : Bool) (categories : List SiteCategory) : Bool :=
  !withinArt3 && !categories.isEmpty

theorem designatedOutsideArt3Prohibited :
    prohibitedByArt4 false [.cityOrCountyLevelGovernmentDesignation] = true := rfl

example : prohibitedByArt4 false [.culturalRelicProtectionUnit] = true := rfl
example : prohibitedByArt4 false [] = false := rfl
example : prohibitedByArt4 true [.keyFirePreventionArea] = false := rfl

/- 原文
第十条　违反本规定，未经许可非法生产、经营、储存、运输烟花爆竹的，由有关主管部门按照有关法律、法规的规定处罚。
-/

/- 非法经营等活动的处罚职责。未经许可非法从事四类活动的，由有关主管部门依相关法律法规处罚 -/
inductive FireworkActivity where
  | production | trade | storage | transport | other
  deriving DecidableEq

inductive Art10Disposition where
  | competentDepartmentUnderApplicableLaws | outsideArt10
  deriving DecidableEq

def art10Disposition (activity : FireworkActivity)
    (licensed otherwiseClassifiedAsIllegal : Bool) : Art10Disposition :=
  if !licensed && otherwiseClassifiedAsIllegal && activity != .other then
    .competentDepartmentUnderApplicableLaws
  else
    .outsideArt10

theorem unlicensedIllegalTradeReferred :
    art10Disposition .trade false true = .competentDepartmentUnderApplicableLaws := rfl

example : art10Disposition .storage false true = .competentDepartmentUnderApplicableLaws := rfl
example : art10Disposition .transport true true = .outsideArt10 := rfl

end LocalLaw.«山西省».«长治市».«长治市禁止燃放烟花爆竹规定».Extra2
