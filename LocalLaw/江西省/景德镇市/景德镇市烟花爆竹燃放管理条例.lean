import Std

/- 《景德镇市烟花爆竹燃放管理条例》
景德镇市人民代表大会 · 索引公布日 2019-10-14，施行日 2020-01-01
https://flk.npc.gov.cn/detail?id=ff8080816e885374016e8b8e3e850295
-/

namespace LocalLaw.«江西省».«景德镇市».«景德镇市烟花爆竹燃放管理条例»

/- 原文
第一条　为了加强烟花爆竹燃放安全管理，减少环境污染，保障公共安全和人身、财产安全，根据《中华人民共和国大气污染防治法》、国务院《烟花爆竹安全管理条例》和其他有关法律、法规的规定，结合本市实际，制定本条例。
-/

/- 立法目的中的环境与权益。立法目的同时涵盖减少环境污染和保障公共、人身、财产安全。 -/
def statedPublicPurposes (pollutionReduction publicPersonalPropertySafety : Bool) : Bool :=
  pollutionReduction && publicPersonalPropertySafety

theorem statedPublicPurposesRequiresBoth (pollutionReduction publicPersonalPropertySafety : Bool)
    (h : statedPublicPurposes pollutionReduction publicPersonalPropertySafety = true) : pollutionReduction = true ∧ publicPersonalPropertySafety = true := by
  exact Bool.and_eq_true_iff.mp h

example : statedPublicPurposes true true = true := by decide
example : statedPublicPurposes true false = false := by decide

/- 原文
第二条　本市行政区域内烟花爆竹燃放管理适用本条例。
市、县（市、区）人民政府应当根据本行政区域的实际情况依法确定禁止燃放烟花爆竹的区域，并向社会公布。
-/

/- 第二款禁放区域行政决定。市、县（市、区）政府依法确定禁放区域，并向社会公布。 -/
def zoneDesignationSteps (lawfulDesignation publicAnnouncement : Bool) : Bool :=
  lawfulDesignation && publicAnnouncement

theorem zoneDesignationStepsRequiresBoth (lawfulDesignation publicAnnouncement : Bool)
    (h : zoneDesignationSteps lawfulDesignation publicAnnouncement = true) : lawfulDesignation = true ∧ publicAnnouncement = true := by
  exact Bool.and_eq_true_iff.mp h

example : zoneDesignationSteps true true = true := by decide
example : zoneDesignationSteps true false = false := by decide

/- 原文
第三条　下列地点，禁止燃放烟花爆竹：
（一）文物保护、保存单位和自然保护区；
（二）车站、码头、机场等交通枢纽以及铁路线路安全保护区内；
（三）加油站、液化石油站、煤气站及粮、棉、油、麻等易燃易爆物品生产、销售、储存、使用单位；
（四）输变电设施安全保护区内和架空通讯线路附近；
（五）国家机关、医疗机构、幼儿园、学校、敬老院；
（六）工厂、矿山内严禁烟火的场所，山林、绿地等重点防火区；
（七）公园、商场、集贸市场、公共娱乐场所等人员密集的场所；
（八）市、县（市、区）人民政府规定的禁止燃放烟花爆竹的其他地点。
禁止燃放烟花爆竹的地点及周边具体范围，由市、县（市、区）人民政府设置明显的禁止燃放烟花爆竹警示标志，任何单位和个人不得擅自移动、损毁。
-/

/- 第二款警示标志设置责任。禁放地点及周边具体范围由市、县（市、区）政府设置明显警示标志。 -/
inductive SignDuty where
  | applies
  | outsideClause
  deriving DecidableEq

def governmentSignDuty (withinDesignatedSignScope : Bool) : SignDuty :=
  if withinDesignatedSignScope then .applies else .outsideClause

theorem governmentSignDutyWhenTriggered : governmentSignDuty true = .applies := rfl

example : governmentSignDuty true = .applies := by decide
example : governmentSignDuty false = .outsideClause := by decide

/- 原文
第五条　市、县（市、区）人民政府负责本行政区域内烟花爆竹燃放管理工作，建立工作协调机制，督促有关部门履行监督管理职责。
-/

/- 市县政府协调与督促职责。市、县（市、区）政府建立工作协调机制，督促有关部门履责。 -/
def governmentCoordinationDuties (coordinationMechanism departmentOversight : Bool) : Bool :=
  coordinationMechanism && departmentOversight

theorem governmentCoordinationDutiesRequiresBoth (coordinationMechanism departmentOversight : Bool)
    (h : governmentCoordinationDuties coordinationMechanism departmentOversight = true) : coordinationMechanism = true ∧ departmentOversight = true := by
  exact Bool.and_eq_true_iff.mp h

example : governmentCoordinationDuties true true = true := by decide
example : governmentCoordinationDuties true false = false := by decide

/- 原文
第七条　各级人民政府及其有关部门和街道办事处、居（村）民委员会应当开展禁止燃放烟花爆竹的宣传教育活动。
广播、电视、报刊、网络等新闻媒体，应当做好禁止燃放烟花爆竹的宣传工作。
学校应当对学生进行依法、文明、安全燃放烟花爆竹的教育。
监护人应当对被监护人燃放烟花爆竹的行为进行教育和管理。
-/

/- 学校与监护人教育职责。学校承担学生教育职责，监护人承担被监护人燃放行为的教育和管理职责。 -/
def studentAndGuardianDuties (schoolEducation guardianEducationAndManagement : Bool) : Bool :=
  schoolEducation && guardianEducationAndManagement

theorem studentAndGuardianDutiesRequiresBoth (schoolEducation guardianEducationAndManagement : Bool)
    (h : studentAndGuardianDuties schoolEducation guardianEducationAndManagement = true) : schoolEducation = true ∧ guardianEducationAndManagement = true := by
  exact Bool.and_eq_true_iff.mp h

example : studentAndGuardianDuties true true = true := by decide
example : studentAndGuardianDuties true false = false := by decide

/- 原文
第十二条　违反本条例规定，在禁止燃放烟花爆竹的区域非法销售烟花爆竹的，依照国务院《烟花爆竹安全管理条例》的有关规定予以处罚。
-/

/- 处罚依据转引。对禁放区域内的非法销售，适用国务院条例有关处罚规定。 -/
inductive PenaltyReferral where
  | applies
  | outsideClause
  deriving DecidableEq

def stateCouncilPenaltyReferral (illegalSaleInProhibitedArea : Bool) : PenaltyReferral :=
  if illegalSaleInProhibitedArea then .applies else .outsideClause

theorem stateCouncilPenaltyReferralWhenTriggered : stateCouncilPenaltyReferral true = .applies := rfl

example : stateCouncilPenaltyReferral true = .applies := by decide
example : stateCouncilPenaltyReferral false = .outsideClause := by decide

/- 原文
第十四条　违反本条例规定，企业被处罚的，处罚记录录入企业信用信息公示系统。
-/

/- 企业信用记录程序。企业因违反本条例受到处罚时，其处罚记录录入企业信用信息公示系统。 -/
inductive CreditRecordDuty where
  | applies
  | outsideClause
  deriving DecidableEq

def enterpriseCreditRecord (enterprisePenalizedUnderOrdinance : Bool) : CreditRecordDuty :=
  if enterprisePenalizedUnderOrdinance then .applies else .outsideClause

theorem enterpriseCreditRecordWhenTriggered : enterpriseCreditRecord true = .applies := rfl

example : enterpriseCreditRecord true = .applies := by decide
example : enterpriseCreditRecord false = .outsideClause := by decide

/- 原文
第十五条　市、县（市、区）人民政府及其有关部门在烟花爆竹燃放管理工作中滥用职权、玩忽职守、徇私舞弊的，对直接负责的主管人员和其他直接责任人员依法给予处分。
-/

/- 违法履职的直接责任人员。符合条文所列违法履职情形时，对直接负责的主管人员和其他直接责任人员依法给予处分。 -/
def directPersonnelDiscipline (responsibleSupervisorsDisciplined otherDirectPersonnelDisciplined : Bool) : Bool :=
  responsibleSupervisorsDisciplined && otherDirectPersonnelDisciplined

theorem directPersonnelDisciplineRequiresBoth (responsibleSupervisorsDisciplined otherDirectPersonnelDisciplined : Bool)
    (h : directPersonnelDiscipline responsibleSupervisorsDisciplined otherDirectPersonnelDisciplined = true) : responsibleSupervisorsDisciplined = true ∧ otherDirectPersonnelDisciplined = true := by
  exact Bool.and_eq_true_iff.mp h

example : directPersonnelDiscipline true true = true := by decide
example : directPersonnelDiscipline true false = false := by decide

end LocalLaw.«江西省».«景德镇市».«景德镇市烟花爆竹燃放管理条例»
