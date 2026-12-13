import Std

/- 《广州市禁止滥食野生动物条例》
广州市人民代表大会常务委员会 · 索引公布日 2020-05-14，施行日 2020-06-01
https://flk.npc.gov.cn/detail?id=ff808081736ba7420173eb06c70d392f
-/

namespace LocalLaw.«广东省».«广州市».«广州市禁止滥食野生动物条例»

/- 原文
第一条　为了维护生物安全和生态安全，防范重大公共卫生风险，保障人民群众生命健康安全，养成健康文明生活方式和良好饮食习惯，根据《全国人民代表大会常务委员会关于全面禁止非法野生动物交易、革除滥食野生动物陋习、切实保障人民群众生命健康安全的决定》和《中华人民共和国野生动物保护法》等法律、法规，结合本市实际，制定本条例。
-/

/- 禁止滥食野生动物条例的立法目的。列举条文明确提出的生物安全、生态安全、公共卫生风险防范、生命健康和生活饮食习惯目的。 -/
inductive PolicyObjective where
  | biosecurity | ecologicalSafety | publicHealthRiskPrevention | lifeAndHealth | healthyCivilizedLifestyle | goodDietaryHabits | parkingManagement

def isStatedPurpose : PolicyObjective → Bool
  | .biosecurity | .ecologicalSafety | .publicHealthRiskPrevention | .lifeAndHealth | .healthyCivilizedLifestyle | .goodDietaryHabits => true
  | .parkingManagement => false

theorem statedPurposeBoundary :
    isStatedPurpose .biosecurity = true ∧ isStatedPurpose .parkingManagement = false := by decide

example : isStatedPurpose .ecologicalSafety = true := by decide
example : isStatedPurpose .parkingManagement = false := by decide

/- 原文
第三条　任何单位和个人不得以食用为目的猎捕、人工繁育、人工饲养禁止食用的野生动物。
因科研、展示、药用、物种保护等非食用用途需要猎捕、人工繁育、人工饲养禁止食用的野生动物的，依照有关法律、法规规定执行。
-/

/- 捕猎、人工繁育和人工饲养禁止食用的野生动物。仅判断本条第一款的禁止条件，非食用用途另依有关法律法规。 -/
inductive WildlifeActivity where
  | hunting | artificialBreeding | artificialRaising

def foodPurposeProhibited (activity : WildlifeActivity) (bannedSpecies foodPurpose : Bool) : Bool :=
  match activity with
  | .hunting | .artificialBreeding | .artificialRaising => bannedSpecies && foodPurpose

theorem foodPurposeRequiresBoth (activity : WildlifeActivity) (bannedSpecies foodPurpose : Bool) :
    foodPurposeProhibited activity bannedSpecies foodPurpose = (bannedSpecies && foodPurpose) := by
  cases activity <;> rfl

example : foodPurposeProhibited .hunting true true = true := by decide
example : foodPurposeProhibited .artificialRaising true false = false := by decide

/- 原文
第五条　酒楼、餐馆、食堂、农庄、会所等餐饮服务提供者不得购买、储存、加工、出售禁止食用的野生动物及其制品，不得提供使用禁止食用的野生动物及其制品制作的食品。
酒楼、餐馆、食堂、农庄、会所等餐饮服务提供者不得制作含有禁止食用的野生动物及其制品的名称、别称、图案的招牌、菜谱或者其他宣传资料，用以招徕、诱导顾客。
-/

/- 餐饮服务提供者的经营及宣传行为。禁止相关购买、储存、加工、出售、供餐，以及用于招徕或诱导顾客的相关宣传。 -/
inductive CateringConduct where
  | buying | storing | processing | selling | servingFood | makingPromotion

def cateringProhibited (conduct : CateringConduct)
    (cateringProvider coveredObject solicitingCustomers : Bool) : Bool :=
  cateringProvider && coveredObject &&
    match conduct with
    | .makingPromotion => solicitingCustomers
    | .buying | .storing | .processing | .selling | .servingFood => true

theorem cateringPromotionRequiresSolicitation (purpose : Bool) :
    cateringProhibited .servingFood true true purpose = true ∧
    cateringProhibited .makingPromotion true true purpose = purpose := by
  cases purpose <;> decide

example : cateringProhibited .makingPromotion true true true = true := by decide
example : cateringProhibited .makingPromotion true true false = false := by decide

/- 原文
第六条　任何单位和个人不得以药膳的名义食用或者经营禁止食用的野生动物及其制品。
禁止食用的野生动物及其制品作为药品使用的，应当遵守有关药品管理的法律、法规。
-/

/- 药膳名义下的食用和经营。判断以药膳名义食用或经营禁止食用的野生动物及其制品的禁止条件。 -/
inductive MedicinalMealConduct where
  | eating | trading

def medicinalMealProhibited (conduct : MedicinalMealConduct) (coveredObject medicinalMealClaim : Bool) : Bool :=
  match conduct with
  | .eating | .trading => coveredObject && medicinalMealClaim

theorem medicinalMealRequiresBoth (conduct : MedicinalMealConduct) :
    medicinalMealProhibited conduct true true = true ∧
    medicinalMealProhibited conduct false true = false ∧
    medicinalMealProhibited conduct true false = false := by
  cases conduct <;> decide

example : medicinalMealProhibited .trading true true = true := by decide
example : medicinalMealProhibited .eating false true = false := by decide

/- 原文
第十一条　市各级人民政府及其林业、农业农村等行政管理部门应当采取多种方式，组织开展禁止滥食野生动物的宣传教育和科学知识普及工作，提高市民生命健康安全意识和对野生动物的保护意识。
教育行政管理部门应当指导学校开展禁止滥食野生动物知识教育。
司法行政部门应当加强对国家、省和市出台的有关禁止滥食野生动物法律、法规的宣传教育工作。
工会、共青团、妇联、工商联等人民团体和居民委员会、村民委员会应当结合各自的职能和地方实际情况，灵活运用各种方式开展禁止滥食野生动物的宣传教育。
新闻媒体应当加强禁止滥食野生动物的宣传和舆论监督。
-/

/- 宣传教育分工。按原文核对教育行政管理部门、司法行政部门与新闻媒体的明确职责。 -/
inductive EducationBody where
  | educationAdministration | justiceAdministration | newsMedia

inductive EducationDuty where
  | guideSchools | publicizeLaws | publicizeBan | publicOpinionOversight

def hasEducationDuty : EducationBody → EducationDuty → Bool
  | .educationAdministration, .guideSchools => true
  | .justiceAdministration, .publicizeLaws => true
  | .newsMedia, .publicizeBan | .newsMedia, .publicOpinionOversight => true
  | _, _ => false

theorem schoolGuidanceAndMediaOversight :
    hasEducationDuty .educationAdministration .guideSchools = true ∧
    hasEducationDuty .newsMedia .publicOpinionOversight = true := by decide

example : hasEducationDuty .justiceAdministration .publicizeLaws = true := by decide
example : hasEducationDuty .newsMedia .guideSchools = false := by decide

/- 原文
第十三条　公职人员、先进模范人物、社会公众人物应当在禁止滥食野生动物工作中发挥表率作用。
-/

/- 发挥表率作用的主体。判断公职人员、先进模范人物或社会公众人物是否具备本条列举的主体身份。 -/
def hasRoleModelDuty (publicOfficial exemplaryFigure publicFigure : Bool) : Bool :=
  publicOfficial || exemplaryFigure || publicFigure

theorem singleListedRoleQualifies :
    hasRoleModelDuty true false false = true ∧
    hasRoleModelDuty false true false = true ∧
    hasRoleModelDuty false false true = true := by decide

example : hasRoleModelDuty false false true = true := by decide
example : hasRoleModelDuty false false false = false := by decide

/- 原文
第十八条　市人民政府应当与海关建立禁止滥食野生动物的执法协作机制，支持海关依法查处禁止食用的野生动物及其制品进出口违法行为。
-/

/- 市政府与海关的执法协作。区分市政府与海关之间的协作义务和对照机关组合。 -/
inductive PublicAuthority where
  | cityGovernment | districtGovernment | customs

def requiresCustomsCooperation : PublicAuthority → PublicAuthority → Bool
  | .cityGovernment, .customs => true
  | _, _ => false

theorem cityGovernmentAndCustomsNamed :
    requiresCustomsCooperation .cityGovernment .customs = true ∧
    requiresCustomsCooperation .districtGovernment .customs = false := by decide

example : requiresCustomsCooperation .cityGovernment .customs = true := by decide
example : requiresCustomsCooperation .cityGovernment .districtGovernment = false := by decide

/- 原文
第十九条　市、区人民代表大会常务委员会可以通过执法检查、听取专项工作报告、询问和质询等方式加强对禁止滥食野生动物工作的监督。
-/

/- 市、区人大常委会的监督。核对市、区人大常委会可以采用的明列监督方式。 -/
inductive OversightBody where
  | cityCongressStandingCommittee | districtCongressStandingCommittee | municipalGovernment

inductive OversightMethod where
  | enforcementInspection | specialReport | inquiry | interpellation | permitApproval

def hasListedOversightMethod (body : OversightBody) (method : OversightMethod) : Bool :=
  match body, method with
  | .municipalGovernment, _ | _, .permitApproval => false
  | _, _ => true

theorem reportsAndInterpellationsListed :
    hasListedOversightMethod .cityCongressStandingCommittee .specialReport = true ∧
    hasListedOversightMethod .districtCongressStandingCommittee .interpellation = true := by decide

example : hasListedOversightMethod .districtCongressStandingCommittee .inquiry = true := by decide
example : hasListedOversightMethod .cityCongressStandingCommittee .permitApproval = false := by decide

end LocalLaw.«广东省».«广州市».«广州市禁止滥食野生动物条例»
