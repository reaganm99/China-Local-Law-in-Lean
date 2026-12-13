import Std

/- 《吐鲁番市林木保护管理条例》
吐鲁番市人民代表大会常务委员会 · 索引公布日 2017-06-12，施行日 2017-09-01
https://flk.npc.gov.cn/detail?id=ff8080816eea6bee016f0de1547a64fa
-/

namespace LocalLaw.«新疆维吾尔自治区».«吐鲁番市».«吐鲁番市林木保护管理条例»

/- 原文
第三条　本条例所称的林木资源是指铁路、公路、渠道两旁营造的林木，单位、城镇街区、村庄、学校、园区、部队营区、庭院、居民小区绿化林木，农田防护林以及农田外围荒漠灌木林和针阔叶林，古树名木等林木。
-/

/- 明确列举的林木资源。铁路、公路、渠道两旁营造的林木和农田防护林均属列举范围 -/
inductive ForestExample where
  | railwayPlanting | roadPlanting | canalPlanting | farmlandShelterbelt | unclassified
def isListedForestExample : ForestExample → Bool
  | .railwayPlanting | .roadPlanting | .canalPlanting | .farmlandShelterbelt => true
  | .unclassified => false

theorem listedCanalAndShelterbelt : isListedForestExample .canalPlanting = true ∧ isListedForestExample .farmlandShelterbelt = true := by decide

example : isListedForestExample .railwayPlanting = true := by decide
example : isListedForestExample .unclassified = false := by decide

/- 原文
第七条　区（县）人民政府组织有关部门组建护林队伍，负责所管辖区域内林木资源的日常管理、林业政策[法律法规](http://www.110.com/fagui/)的宣传等工作。
-/

/- 护林队伍的组建及职责。区县人民政府组织有关部门组建护林队伍，承担辖区内林木资源日常管理 -/
def forestPatrolArrangement (districtOrCountyOrganizes teamHandlesLocalDailyManagement : Bool) : Bool :=
  districtOrCountyOrganizes && teamHandlesLocalDailyManagement

theorem forestPatrolArrangementSatisfied : forestPatrolArrangement true true = true := rfl

example : forestPatrolArrangement true true = true := by decide
example : forestPatrolArrangement true false = false := by decide

/- 原文
第十二条　市、区（县）、乡（镇）人民政府应做好林木火灾的预防工作，建立护林防火组织，配齐防火设施，落实防火责任制。
-/

/- 组织和责任制。市、区县、乡镇人民政府应建立护林防火组织并落实防火责任制 -/
def forestFireAdministration (organizationEstablished responsibilitySystemImplemented : Bool) : Bool :=
  organizationEstablished && responsibilitySystemImplemented

theorem forestFireAdministrationSatisfied : forestFireAdministration true true = true := rfl

example : forestFireAdministration true true = true := by decide
example : forestFireAdministration true false = false := by decide

/- 原文
第十六条　林木病虫害防治实行谁管理谁防治，发生林木病虫害时，管护人员应当及时向当地林业主管部门报告，林业主管部门接到报告后应当及时组织除治，控制和防止林木病虫害扩散和蔓延。
-/

/- 病虫害情况报告程序。发生林木病虫害时，管护人员应及时向当地林业主管部门报告 -/
def forestPestReportingMet (pestsObserved timelyLocalForestryReport : Bool) : Bool :=
  !pestsObserved || timelyLocalForestryReport

theorem timelyReportMeetsDuty (outbreak : Bool) : forestPestReportingMet outbreak true = true := by cases outbreak <;> rfl

example : forestPestReportingMet true true = true := by decide
example : forestPestReportingMet true false = false := by decide

/- 原文
第十七条　苗木调运严格按照《中华人民共和国植物检疫条例》等有关法律法规执行，落实检疫要求书和检疫登记备案等制度，实行产地检疫、调运检疫、复检和检疫动态监管，防止林木病虫害的传播。
-/

/- 苗木调运检疫文书制度。苗木调运应落实检疫要求书及检疫登记备案制度 -/
def seedlingDocumentation (requirementsDocumentImplemented quarantineRegistrationImplemented : Bool) : Bool :=
  requirementsDocumentImplemented && quarantineRegistrationImplemented

theorem seedlingDocumentationSatisfied : seedlingDocumentation true true = true := rfl

example : seedlingDocumentation true true = true := by decide
example : seedlingDocumentation true false = false := by decide

/- 原文
第二十二条　违反本条例第十六条规定，隐瞒或者虚报林木病虫害情况、发生林木病虫害不除治或者除治不力，造成林木病虫害蔓延成灾的，责令限期除治、赔偿损失，可以并处一百元至二千元的罚款。构成犯罪的，依法追究刑事责任。
-/

/- 可并处的罚款幅度。所列违法行为造成病虫害蔓延成灾时可并处一百元至二千元罚款 -/
def forestPestFineInRange (yuan : Nat) : Bool :=
  decide (100 ≤ yuan ∧ yuan ≤ 2000)

theorem forestPestFineEndpoints : forestPestFineInRange 100 = true ∧ forestPestFineInRange 2000 = true := by decide

example : forestPestFineInRange 1000 = true := by decide
example : forestPestFineInRange 2001 = false := by decide

/- 原文
第二十八条　当事人对行政处罚决定不服的，可依法申请复议或者向人民法院提起行政诉讼。
-/

/- 行政处罚争议救济。当事人不服行政处罚决定时，可依法申请复议或向人民法院提起行政诉讼 -/
inductive PenaltyChallenge where
  | reconsideration | administrativeSuit | other
def authorizedPenaltyChallenge (disputesDecision meetsLegalConditions : Bool) : PenaltyChallenge → Bool
  | .reconsideration | .administrativeSuit => disputesDecision && meetsLegalConditions
  | .other => false

theorem bothPenaltyChallengeRoutes : authorizedPenaltyChallenge true true .reconsideration = true ∧ authorizedPenaltyChallenge true true .administrativeSuit = true := by decide

example : authorizedPenaltyChallenge true true .administrativeSuit = true := by decide
example : authorizedPenaltyChallenge true false .reconsideration = false := by decide

end LocalLaw.«新疆维吾尔自治区».«吐鲁番市».«吐鲁番市林木保护管理条例»
