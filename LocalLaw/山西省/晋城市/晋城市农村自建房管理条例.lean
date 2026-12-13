import Std

/- 《晋城市农村自建房管理条例》
晋城市人民代表大会常务委员会 · 索引公布日 2022-01-17，施行日 2022-05-01
https://flk.npc.gov.cn/detail?id=ff8081817fc0f0f0017fd39125e55385
-/

namespace LocalLaw.«山西省».«晋城市».«晋城市农村自建房管理条例»

/- 原文
第十一条　县（市、区）、乡（镇）国土空间规划和村庄规划应当对农村自建房建设实行区域分类管控：
（一）适建区域可以办理宅基地用地审批、乡村建设规划许可；
（二）限建区域不得新增村庄建设用地，允许原拆原建和利用村内闲置宅基地；
（三）禁建区域不得新建、改建、扩建、翻建。
-/

/- 限建区域的宅基地建设方式。限建区域不得新增村庄建设用地，条文明示允许原拆原建和使用村内闲置宅基地。 -/
def restrictedZoneModeAllowed (addsVillageConstructionLand rebuildsOnOriginalSite usesIdleVillageHomestead : Bool) : Bool :=
  !addsVillageConstructionLand && (rebuildsOnOriginalSite || usesIdleVillageHomestead)

theorem restrictedZoneRejectsNewLand (rebuildsOnOriginalSite usesIdleVillageHomestead : Bool) :
    restrictedZoneModeAllowed true rebuildsOnOriginalSite usesIdleVillageHomestead = false := by
  rfl

example : restrictedZoneModeAllowed false false true = true := rfl
example : restrictedZoneModeAllowed false false false = false := rfl

/- 原文
第二十一条　依法成立的具有农村自建房建设资质的建筑设计、施工、监理单位，可以在本市行政区域内依法承揽农村自建房的设计、施工、监理项目。
具有住房城乡建设领域相关行业执业资格的专业技术人员以及经培训合格的农村建筑工匠，可以在本市行政区域内依法承揽农村自建房的设计、监理项目。
承揽农村自建房建设业务的单位和个人应当严格执行国家相关标准、规范和操作规程等，对承揽的房屋工程质量终身负责。
-/

/- 本市行政区域内设计、施工、监理项目的承揽主体资格。依法成立且有农村自建房建设资质的单位可依法承揽三类项目。具备相关执业资格的专业技术人员和经培训合格的农村建筑工匠可依法承揽设计、监理项目。 -/
inductive HouseProject where
  | design | construction | supervision

inductive HouseContractor where
  | organization (lawfullyEstablished qualified : Bool)
  | individual (qualifiedProfessional trainedRuralCraftsperson : Bool)

def meetsContractorConditions (inCity : Bool) (contractor : HouseContractor) (project : HouseProject) : Bool :=
  inCity && match contractor, project with
    | .organization established qualified, _ => established && qualified
    | .individual _ _, .construction => false
    | .individual professional craftsperson, _ => professional || craftsperson

theorem individualDoesNotQualifyForConstruction
    (professional craftsperson : Bool) :
    meetsContractorConditions true (.individual professional craftsperson) .construction = false := by
  rfl

example : meetsContractorConditions true (.individual false true) .supervision = true := rfl
example : meetsContractorConditions true (.organization false true) .construction = false := rfl
example : meetsContractorConditions false (.organization true true) .design = false := rfl

end LocalLaw.«山西省».«晋城市».«晋城市农村自建房管理条例»


/- 《晋城市农村自建房管理条例》
晋城市人民代表大会常务委员会 · 索引公布日 2022-01-17，施行日 2022-05-01
https://flk.npc.gov.cn/detail?id=ff8081817fc0f0f0017fd39125e55385
-/

namespace LocalLaw.«山西省».«晋城市».«晋城市农村自建房管理条例».Extra30

/- 原文
第三十条　县（市、区)人民政府应当建立农村自建房用作经营场所的预警、监管、查处工作机制,并将其纳入社会治安综合治理范畴。
-/

/- 农村自建经营房的县级管理责任。县级政府应建立预警、监管、查处工作机制并纳入社会治安综合治理。 -/
def countyRequirementsMet
    (ruralSelfBuilt businessUse warning oversight enforcement integratedGovernance : Bool) : Bool :=
  !(ruralSelfBuilt && businessUse) || (warning && oversight && enforcement && integratedGovernance)

theorem businessPremisesRequireAllFour (w o e g : Bool) :
    countyRequirementsMet true true w o e g = (w && o && e && g) := rfl

example : countyRequirementsMet true true true true true true = true := by decide
example : countyRequirementsMet true true true true false true = false := by decide

end LocalLaw.«山西省».«晋城市».«晋城市农村自建房管理条例».Extra30
