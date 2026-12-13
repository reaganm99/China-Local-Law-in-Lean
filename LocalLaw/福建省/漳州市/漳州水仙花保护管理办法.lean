import Std

/- 《漳州水仙花保护管理办法》
漳州市人民代表大会常务委员会 · 索引公布日 2021-12-21，施行日 2022-03-01
https://flk.npc.gov.cn/detail?id=ff8081817e008eb5017e08cae76a1cef
-/

namespace LocalLaw.«福建省».«漳州市».«漳州水仙花保护管理办法»

/- 原文
第八条　漳州水仙花传统种植区以龙海区九湖镇为主要区域，实行分级保护，分为一级传统种植区和二级传统种植区。
一级传统种植区和二级传统种植区具体范围以漳州水仙花保护专项规划确定的范围为准。
-/

/- 传统种植区分级和范围。以龙海区九湖镇为主要区域，具体边界依据专项规划划定的一、二级范围 -/
def mainTraditionalPlantingArea : String := "龙海区九湖镇"

def traditionalPlantingArea (inGradeOne inGradeTwo : Bool) : Bool :=
  inGradeOne || inGradeTwo

theorem outsideBothPlanGradesExcluded :
    traditionalPlantingArea false false = false := by decide

example : traditionalPlantingArea false true = true := by decide
example : traditionalPlantingArea false false = false := by decide

/- 原文
第十七条　发挥漳州水仙花龙头企业和专业合作社示范带头作用，鼓励支持开展涉及漳州水仙花保护发展相关项目的策划、融资、建设、运营，引导龙头企业、专业合作社和种植户联合经营，提高漳州水仙花生产经营水平，带动漳州水仙花产业发展。
-/

/- 产业保护发展项目及联合经营。鼓励支持相关项目的策划、融资、建设和运营，并引导龙头企业、专业合作社和种植户联合经营 -/
inductive ProjectStage where
  | planning | financing | construction | operation | unrelated

def supportedProjectActivity (conservationOrDevelopmentProject : Bool)
    (stage : ProjectStage) : Bool :=
  match stage with
  | .planning | .financing | .construction | .operation => conservationOrDevelopmentProject
  | .unrelated => false

def guidedJointOperation (leadingEnterprise cooperative grower : Bool) : Bool :=
  leadingEnterprise && cooperative && grower

theorem relevantFinancingSupported : supportedProjectActivity true .financing = true := by decide

example : guidedJointOperation true true true = true := by decide
example : supportedProjectActivity false .financing = false := by decide

/- 原文
第十八条　市市场监督管理部门应当支持引导漳州水仙花生产经营者申请使用"漳州水仙花"地理标志证明商标和地理标志专用标志。
市农业农村部门应当积极引导符合条件的漳州水仙花生产经营者申请"漳州水仙花"农产品地理标志。
-/

/- 地理标志申请的部门职责。市市场监管部门支持引导生产经营者申请证明商标和专用标志，市农业农村部门引导符合条件的生产经营者申请农产品地理标志 -/
inductive MunicipalDepartment where
  | marketRegulation | agricultureAndRuralAffairs

inductive MarkApplication where
  | certificationTrademark | dedicatedSign | agriculturalGI

def applicationGuidance (department : MunicipalDepartment) (application : MarkApplication)
    (producerOrOperator eligible : Bool) : Bool :=
  match department, application with
  | .marketRegulation, .certificationTrademark
  | .marketRegulation, .dedicatedSign => producerOrOperator
  | .agricultureAndRuralAffairs, .agriculturalGI => producerOrOperator && eligible
  | _, _ => false

theorem agriculturalGuidanceRequiresEligibleOperator (operator : Bool) :
    applicationGuidance .agricultureAndRuralAffairs .agriculturalGI operator false = false := by
  cases operator <;> decide

example : applicationGuidance .marketRegulation .dedicatedSign true false = true := by decide
example : applicationGuidance .marketRegulation .agriculturalGI true true = false := by decide

/- 原文
第十九条　"漳州水仙花"地理标志证明商标注册人应当向社会公布使用"漳州水仙花"地理标志证明商标的许可条件和要求，履行地理标志证明商标许可管理职责，并按照规定向国家知识产权局报备许可信息。
"漳州水仙花"地理标志证明商标和地理标志专用标志的使用人，应当按照有关标准种植漳州水仙花，确保产品质量符合标准要求。
-/

/- 证明商标注册人和标志使用人。注册人公布许可条件和要求、履行许可管理职责并依法报备，使用人按照有关标准种植并保证产品达标 -/
def registrantDutiesMet (publicTerms managesLicenses filedWithCNIPA : Bool) : Bool :=
  publicTerms && managesLicenses && filedWithCNIPA

def markUserDutiesMet (cultivationMeetsStandards productMeetsStandards : Bool) : Bool :=
  cultivationMeetsStandards && productMeetsStandards

theorem missingFilingFailsRegistrantDuties :
    registrantDutiesMet true true false = false := by decide

example : registrantDutiesMet true true true = true := by decide
example : markUserDutiesMet true false = false := by decide

/- 原文
第二十条　禁止任何单位和个人擅自使用或者伪造"漳州水仙花"地理标志证明商标和地理标志专用标志，或者使用与地理标志证明商标和地理标志专用标志相近、易产生误解的名称或者标识以及可能误导消费者的文字或者图案标志。
-/

/- 单位和个人使用地理标志的禁令。禁止擅用或伪造标志，使用相近且易误解的名称或标识，以及可能误导消费者的文字或图案标志 -/
def prohibitedMarkConduct (unauthorizedUse counterfeit similarNameOrSign
    liableToConfuse misleadingTextOrGraphic : Bool) : Bool :=
  unauthorizedUse || counterfeit || (similarNameOrSign && liableToConfuse) ||
    misleadingTextOrGraphic

theorem similarityAloneDoesNotTriggerProhibition :
    prohibitedMarkConduct false false true false false = false := by decide

example : prohibitedMarkConduct false false true true false = true := by decide
example : prohibitedMarkConduct false false false true false = false := by decide

/- 原文
第二十三条　本办法关于县（区）人民政府职责的规定，依法适用于漳州招商局经济技术开发区管理委员会、漳州市常山华侨经济开发区管理委员会、福建漳州古雷港经济开发区管理委员会、漳州台商投资区管理委员会、漳州高新技术产业开发区管理委员会。
-/

/- 县（区）人民政府职责的适用范围。县（区）人民政府职责规定依法适用于条文列举的五个管理委员会 -/
inductive AdministrativeBody where
  | merchantsDevelopmentZone | changshanOverseasChineseZone | guleiPortZone
  | taiwaneseInvestmentZone | highTechZone | other

def countyDutyExtension (body : AdministrativeBody) : Bool :=
  match body with
  | .merchantsDevelopmentZone | .changshanOverseasChineseZone | .guleiPortZone
  | .taiwaneseInvestmentZone | .highTechZone => true
  | .other => false

theorem taiwaneseInvestmentZoneCovered :
    countyDutyExtension .taiwaneseInvestmentZone = true := by decide

example : countyDutyExtension .guleiPortZone = true := by decide
example : countyDutyExtension .other = false := by decide

end LocalLaw.«福建省».«漳州市».«漳州水仙花保护管理办法»
