import Std

/- 《三亚市爱国卫生管理办法》
三亚市人民代表大会常务委员会 · 索引公布日 2023-09-21，施行日 2023-09-21
https://flk.npc.gov.cn/detail?id=ff8081818b1e77eb018b239ef64d0e10
-/

namespace LocalLaw.«海南省».«三亚市».«三亚市爱国卫生管理办法»

/- 原文
第一条　为了加强本市爱国卫生工作，促进城乡环境卫生和生态环境持续改善，预防控制疾病，提升社会文明卫生素质，提高全民健康水平和生活品质，根据有关法律、法规，结合本市实际，制定本办法。
-/

/- 立法目的节选。建模改善环境卫生及生态、提高文明卫生素质及生活品质等公共管理目标。 -/
def hygieneCivicPurpose (betterUrbanAndRuralEnvironment improvedCivicHygiene betterQualityOfLife : Bool) : Bool :=
  betterUrbanAndRuralEnvironment && improvedCivicHygiene && betterQualityOfLife

theorem hygieneCivicPurposeRequiresBetterUrbanAndRuralEnvironment (betterUrbanAndRuralEnvironment improvedCivicHygiene betterQualityOfLife : Bool)
    (h : hygieneCivicPurpose betterUrbanAndRuralEnvironment improvedCivicHygiene betterQualityOfLife = true) : betterUrbanAndRuralEnvironment = true := by
  cases betterUrbanAndRuralEnvironment <;> simp [hygieneCivicPurpose] at h ⊢

example : hygieneCivicPurpose true true true = true := by decide
example : hygieneCivicPurpose false true true = false := by decide

/- 原文
第三条　本办法所称爱国卫生工作，是指为提高全民健康水平而开展的社会性、群众性卫生活动，主要包括健康教育与健康促进、环境卫生治理和卫生（健康）创建、吸烟控制、厕所建设管理、病媒生物预防控制等工作。
-/

/- 工作范围节选。将健康教育促进、环境卫生与创建、控烟、厕所建设管理作为事务类型，未建模病媒防控。 -/
inductive CivicHygieneWork where
  | education | environmentalHygiene | tobaccoControl | toiletManagement

def civicHygieneScope (work : Option CivicHygieneWork) (socialMassActivity healthPurpose : Bool) : Bool :=
  work.isSome && socialMassActivity && healthPurpose

theorem publicToiletManagementIncluded :
    civicHygieneScope (some .toiletManagement) true true = true := by decide

example : civicHygieneScope (some .tobaccoControl) true true = true := by decide
example : civicHygieneScope (some .education) false true = false := by decide

/- 原文
第八条　鼓励单位和个人以各种形式为爱国卫生工作提供资金、技术支持。
-/

/- 社会支持。资金或技术支持均为鼓励形式。 -/
def encouragedHygieneSupport (forHygiene funds technical : Bool) : Bool :=
  forHygiene && (funds || technical)

theorem technicalSupportSuffices (funds : Bool) :
    encouragedHygieneSupport true funds true = true := by simp [encouragedHygieneSupport]

example : encouragedHygieneSupport true false true = true := by decide
example : encouragedHygieneSupport false true false = false := by decide

/- 原文
第十七条　报刊、广播、电视、网站等媒体应当积极开展卫生知识宣传和健康教育。在传染病流行或者突发公共卫生事件期间，应当正确引导卫生防病的舆论导向，配合做好相关健康教育工作，促进疾病防治工作的有效开展。
车站、机场、港口、酒店、超市、广场、公园、景区、影剧院等公共场所、住宅小区应当设置健康教育宣传栏，开展健康教育宣传。
-/

/- 一般健康宣传。建模媒体的常规卫生知识宣传和健康教育，以及公共场所和住宅小区的宣传栏与教育要求。 -/
def mediaEducationComplete (hygienePublicity education : Bool) : Bool :=
  hygienePublicity && education

def venueEducationComplete (covered hasBoard education : Bool) : Bool :=
  !covered || (hasBoard && education)

theorem boardAloneInsufficient : venueEducationComplete true true false = false := by decide

example : venueEducationComplete true true true = true := by decide
example : venueEducationComplete true false true = false := by decide
example : mediaEducationComplete false true = false := by decide

/- 原文
第十九条　本市爱国卫生工作以社区、村（居）为网格单元，采用城市网格化管理信息平台进行综合管理，实行分级包点责任制和多位一体的网格化管理机制。
-/

/- 网格化管理。建模社区村居网格、平台、分级包点与多位一体机制。 -/
def hygieneGridManagement (communityOrVillageGrid integratedInformationPlatform tieredAssignedResponsibility integratedGridMechanism : Bool) : Bool :=
  communityOrVillageGrid && integratedInformationPlatform && tieredAssignedResponsibility && integratedGridMechanism

theorem hygieneGridManagementRequiresCommunityOrVillageGrid (communityOrVillageGrid integratedInformationPlatform tieredAssignedResponsibility integratedGridMechanism : Bool)
    (h : hygieneGridManagement communityOrVillageGrid integratedInformationPlatform tieredAssignedResponsibility integratedGridMechanism = true) : communityOrVillageGrid = true := by
  cases communityOrVillageGrid <;> simp [hygieneGridManagement] at h ⊢

example : hygieneGridManagement true true true true = true := by decide
example : hygieneGridManagement false true true true = false := by decide

/- 原文
第二十五条　市、区人民政府应当组织开展城乡环境卫生综合整治，加强环境卫生管理，推进城乡垃圾、污水、厕所等公共卫生基础设施建设，推动爱国卫生运动与传染病、慢性病防控等紧密结合，持续改善城乡生产、生活等卫生条件，推进城乡环境卫生优质均衡发展。
-/

/- 城乡环境整治节选。建模市区政府的综合整治、卫生管理及垃圾污水厕所基础设施推进。 -/
def environmentalHygieneWork (jointCleanup hygieneManagement wasteInfrastructure sewageInfrastructure toiletInfrastructure : Bool) : Bool :=
  jointCleanup && hygieneManagement && wasteInfrastructure && sewageInfrastructure && toiletInfrastructure

theorem environmentalHygieneWorkRequiresJointCleanup (jointCleanup hygieneManagement wasteInfrastructure sewageInfrastructure toiletInfrastructure : Bool)
    (h : environmentalHygieneWork jointCleanup hygieneManagement wasteInfrastructure sewageInfrastructure toiletInfrastructure = true) : jointCleanup = true := by
  cases jointCleanup <;> simp [environmentalHygieneWork] at h ⊢

example : environmentalHygieneWork true true true true true = true := by decide
example : environmentalHygieneWork false true true true true = false := by decide

/- 原文
第二十七条　住宅小区公共场所的卫生管理工作，由业主委托的物业服务人负责；未委托物业服务人的住宅小区，由住宅小区业主共同负责。
-/

/- 住宅小区公共场所责任。委托物业服务人时由受托人负责，未委托时业主共同负责。 -/
inductive HygieneManager where
  | propertyServiceProvider | ownersJointly
  deriving DecidableEq

def residentialHygieneManager (appointed : Bool) : HygieneManager :=
  if appointed then .propertyServiceProvider else .ownersJointly

theorem ownersResponsibleWithoutAppointment :
    residentialHygieneManager false = .ownersJointly := by decide

example : residentialHygieneManager true = .propertyServiceProvider := by decide
example : residentialHygieneManager true ≠ .ownersJointly := by decide

/- 原文
第四十二条　违反本办法第二十八条规定，在市区内饲养鸡、鸭、鹅、兔、羊、猪、牛等家畜家禽的，由综合行政执法部门依照有关法律、法规的规定予以处罚。
-/

/- 市区饲养处罚路径。将市区内饲养条文所列家畜家禽且违反第二十八条作为综合行政执法处罚路径的条件。 -/
def livestockPenaltyRoute (urbanArea livestockOrPoultry violatesArt28 : Bool) : Bool :=
  urbanArea && livestockOrPoultry && violatesArt28

theorem outsideUrbanAreaBlocksLivestockPenaltyRoute (listed violation : Bool) :
    livestockPenaltyRoute false listed violation = false := by simp [livestockPenaltyRoute]

example : livestockPenaltyRoute true true true = true := by decide
example : livestockPenaltyRoute true true false = false := by decide

/- 原文
第四十八条　违反本办法的行为，本办法未设定处罚但有关法律、法规已设定处罚的，从其规定。
-/

/- 兜底处罚。本办法违反行为未被本办法设罚而他法已设罚时，适用他法规定。 -/
def hygieneFallback (violated penaltyHere penaltyElsewhere : Bool) : Bool :=
  violated && !penaltyHere && penaltyElsewhere

theorem ownPenaltyBlocksHygieneFallback (violation other : Bool) :
    hygieneFallback violation true other = false := by simp [hygieneFallback]

example : hygieneFallback true false true = true := by decide
example : hygieneFallback true false false = false := by decide

/- 原文
第五十条　本办法自2019年1月1日起施行。
-/

/- 施行日期。采用八位年月日整数表示归档条文所列的施行日期。 -/
def hygieneCommenced (yyyymmdd : Nat) : Prop := 20190101 ≤ yyyymmdd

theorem beforeCommencementOutOfRange (yyyymmdd : Nat)
    (h : yyyymmdd < 20190101) : ¬ hygieneCommenced yyyymmdd :=
  Nat.not_le.mpr h

example : hygieneCommenced 20190101 := by unfold hygieneCommenced; decide
example : ¬ hygieneCommenced 20181231 := by unfold hygieneCommenced; decide

end LocalLaw.«海南省».«三亚市».«三亚市爱国卫生管理办法»
