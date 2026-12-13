import Std

/- 《庆阳市燃气管理条例》
庆阳市人民代表大会常务委员会 · 索引公布日 2022-06-29，施行日 2022-08-01
https://flk.npc.gov.cn/detail?id=ff80818181cdd7a70181d2812cff213f
-/

namespace LocalLaw.«甘肃省».«庆阳市».«庆阳市燃气管理条例»

/- 原文
第二条　在本市行政区域内燃气的规划与建设、经营管理、储备保供与服务使用、设施保护、安全管理与事故处置及相关活动，适用本条例。
天然气、液化石油气的生产，城乡门站以外的天然气管道输送，燃气作为工业生产原料的使用，沼气、秸秆气的生产和使用，不适用本条例。
本条例所称燃气，是指作为燃料使用并符合一定要求的气体燃料，包括天然气（含煤层气）、液化石油气和人工煤气等。
-/

/- 燃气活动适用边界。本市行政区域内所列燃气活动适用条例。天然气和液化石油气生产、城乡门站外管输、工业原料用途和沼气秸秆气的生产使用除外。 -/
inductive GasActivity where
  | regulated | naturalGasOrLpgProduction | pipelineBeyondGate
  | industrialFeedstock | biomassGasProductionOrUse | unrelated

def gasRulesApply (inCity : Bool) (activity : GasActivity) : Bool :=
  inCity && (match activity with | .regulated => true | _ => false)

theorem feedstock_use_excluded :
    gasRulesApply true .industrialFeedstock = false := rfl

example : gasRulesApply true .regulated = true := rfl
example : gasRulesApply false .regulated = false := rfl

/- 原文
第二十九条　市、县（区）住房和城乡建设部门应当会同城乡规划等有关部门按照国家有关标准和规定划定燃气设施保护范围，并向社会公布。
燃气设施保护范围内，禁止从事下列危及燃气设施安全的活动：
（一）建设占压地下燃气管线的建筑物、构筑物或者其他设施；
（二）进行爆破、取土等作业或者动用明火；
（三）倾倒、排放腐蚀性物质；
（四）放置易燃易爆危险物品或者种植深根植物；
（五）其他危及燃气设施安全的活动。
-/

/- 保护范围划定和公布。市、县（区）住建部门会同相关部门依国家规定划定保护范围并向社会公布。 -/
def completesGasZoneDesignation (jointDesignation followsNationalRules publicNotice : Bool) :
    Bool :=
  jointDesignation && followsNationalRules && publicNotice

theorem public_notice_required (jointDesignation followsNationalRules : Bool) :
    completesGasZoneDesignation jointDesignation followsNationalRules false = false := by
  cases jointDesignation <;> cases followsNationalRules <;> rfl

example : completesGasZoneDesignation true true true = true := rfl
example : completesGasZoneDesignation false true true = false := rfl

/- 原文
第四十四条　市、县（区）住房和城乡建设部门应当对本行政区域内燃气重大危险源定期进行监督检查，督促燃气经营者做好重大危险源辩识、安全评估、分级建档、安全监控设施使用等工作。
-/

/- 定期监督检查和督促义务。市、县（区）住房城乡建设部门须定期监督检查辖区燃气重大危险源，并督促经营者开展规定工作。 -/
def performsInspectionDuties (regularInspection supervisionOfOperator : Bool) : Bool :=
  regularInspection && supervisionOfOperator

theorem regular_checks_required :
    performsInspectionDuties false true = false := rfl

example : performsInspectionDuties true true = true := rfl
example : performsInspectionDuties true false = false := rfl

/- 原文
第五十三条　违反本条例规定，县级以上地方人民政府及其住房和城乡建设部门和其他有关部门，不依法作出行政许可决定或者办理批准文件的，发现违法行为或者接到对违法行为的举报不予查处的，或者有其他未依照本条例规定履行职责的行为的，对直接负责的主管人员和其他直接责任人员，依法予以处分；直接负责的主管人员和其他直接责任人员的行为构成犯罪的，依法追究刑事责任。
-/

/- 直接责任人员处分条件。主管政府及有关部门违法办理许可或批准文件、发现或接报违法行为却不查处或有其他失职行为，对直接责任人员依法处分。 -/
def disciplineApplies (directlyResponsible illegalApproval foundViolation reportedViolation
    investigated otherFailure : Bool) : Bool :=
  directlyResponsible &&
    (illegalApproval || ((foundViolation || reportedViolation) && !investigated) || otherFailure)

theorem unhandled_report_triggers_discipline :
    disciplineApplies true false false true false false = true := rfl

example : disciplineApplies true true false false false false = true := rfl
example : disciplineApplies true false false true true false = false := rfl

/- 原文
第五十五条　本条例下列用语的含义：
（一）燃气设施，是指人工煤气生产厂、燃气储配站、门站、气化站、混气站、加气站、灌装站、供应站、调压站、市政燃气管网等的总称，包括市政燃气设施、建筑区划内业主专有部分以外的燃气设施以及户内燃气设施等。
（二）燃气燃烧器具，是指以燃气为燃料的燃烧器具，包括居民家庭和商业用户所使用的燃气灶、热水器、沸水器、采暖器、空调器等器具。
-/

/- 燃气燃烧器具定义。以燃气为燃料的燃烧器具属于本条定义。 -/
def isGasBurningAppliance (isCombustionAppliance fueledByGas : Bool) : Bool :=
  isCombustionAppliance && fueledByGas

theorem gas_burning_appliance_included : isGasBurningAppliance true true = true := rfl

example : isGasBurningAppliance true true = true := rfl
example : isGasBurningAppliance true false = false := rfl

end LocalLaw.«甘肃省».«庆阳市».«庆阳市燃气管理条例»
