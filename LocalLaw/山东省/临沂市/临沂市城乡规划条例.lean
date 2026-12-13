import Std

/- 《临沂市城乡规划条例》
临沂市人民代表大会常务委员会 · 索引公布日 2016-11-26
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127d6ea5815dd
-/

namespace LocalLaw.«山东省».«临沂市».«临沂市城乡规划条例»

/- 原文
第三条　制定和实施城乡规划，应当以人为本，落实创新、协调、绿色、开放、共享的发展理念，遵循下列原则：
（一）坚持城乡统筹、合理布局、节约土地、集约发展，正确处理近期建设与长远发展的关系；
（二）注重改善城乡生态环境，促进资源、能源节约和综合利用，保护耕地、森林、河流、湿地等自然资源；
（三）先规划后建设、先地下后地上，优先发展基础设施和公共服务设施，科学开发和利用地下空间；
（四）妥善保护历史文化遗产，保持沂蒙地方特色和传统风貌；
（五）符合区域人口发展、国防建设、防灾减灾和公共卫生、公共安全需要。
-/

/- 编制实施的一般原则。遵守先规划后建设、先地下后地上的顺序要求。 -/
def planningSequenceMet (planFirst undergroundFirst : Bool) : Bool :=
  planFirst && undergroundFirst

theorem planningSequenceMetExamples : planningSequenceMet true true = true ∧
    planningSequenceMet false true = false := by decide

example : planningSequenceMet true true = true := by decide
example : planningSequenceMet false true = false := by decide

/- 原文
第三十二条　建设单位或者个人取得建设用地规划许可证后，方可办理土地使用权权属证明手续。
-/

/- 土地权属证明办理前置条件。取得建设用地规划许可证是办理权属证明手续的前置条件。 -/
def landTitlePlanningPrerequisite (permitIssued permitBeforeApplication : Bool) : Bool :=
  permitIssued && permitBeforeApplication

theorem landTitlePlanningPrerequisiteExamples : landTitlePlanningPrerequisite true true = true ∧
    landTitlePlanningPrerequisite true false = false := by decide

example : landTitlePlanningPrerequisite true true = true := by decide
example : landTitlePlanningPrerequisite true false = false := by decide

/- 原文
第三十七条　对区域交通影响较大的建设项目，市、县人民政府应当组织公安机关交通管理、城乡规划、住房城乡建设、交通运输等有关部门进行交通影响评价。对道路交通有重大不利影响又无法消除的重大建设项目，城乡规划主管部门不予批准。
-/

/- 项目交通影响评价。项目对区域交通的影响较大时，市县人民政府须组织有关部门评价。 -/
def trafficReviewDuty (cityOrCounty majorRegionalImpact : Bool) : Bool :=
  cityOrCounty && majorRegionalImpact

theorem trafficReviewDutyExamples : trafficReviewDuty true true = true ∧
    trafficReviewDuty true false = false := by decide

example : trafficReviewDuty true true = true := by decide
example : trafficReviewDuty true false = false := by decide

/- 原文
第三十九条　建设单位或者个人取得建设工程规划许可证后，方可办理建设工程施工许可等手续。
-/

/- 施工许可办理前置条件。取得建设工程规划许可证是办理工程施工许可等手续的前置条件。 -/
def constructionPlanningPrerequisite (permitIssued permitBeforeApplication : Bool) : Bool :=
  permitIssued && permitBeforeApplication

theorem constructionPlanningPrerequisiteExamples : constructionPlanningPrerequisite true true = true ∧
    constructionPlanningPrerequisite true false = false := by decide

example : constructionPlanningPrerequisite true true = true := by decide
example : constructionPlanningPrerequisite true false = false := by decide

/- 原文
第六十条　未取得建设工程规划许可证或者未按照建设工程规划许可证的规定进行建设的，由有关主管部门责令停止建设；尚可采取改正措施消除对规划实施影响的，责令限期改正，处建设工程造价百分之五以上百分之十以下的罚款；无法采取改正措施消除对规划实施影响的，依法拆除，不能拆除的，没收实物或者违法收入，可以并处建设工程造价百分之十以下的罚款。 
前款所称无法采取改正措施消除影响应当依法拆除的情形，除《山东省城乡规划条例》规定的以外，还包括以下各项：
（一）擅自占用河道建设经营性建筑物或者构筑物的；
（二）侵占消防、救护、人防工程等紧急通道所属城乡公共空间或者公共服务设施用地的；
（三）擅自在原有建筑上加建非公共使用功能建筑物、构筑物的；
（四）对既有建筑物安全产生影响无法消除的。
-/

/- 可改正情形的罚款幅度。无证或违反许可证规定建设且可以改正消除影响的，罚款比例为百分之五至百分之十，包含两端。 -/
def correctableFineRate (unpermitted permitViolation correctable : Bool) (percent : Nat) : Bool :=
  (unpermitted || permitViolation) && correctable && decide (5 ≤ percent ∧ percent ≤ 10)

theorem correctableFineRateExamples : correctableFineRate true false true 5 = true ∧
    correctableFineRate true false true 11 = false := by decide

example : correctableFineRate true false true 5 = true := by decide
example : correctableFineRate true false true 11 = false := by decide

/- 原文
第六十二条　本条例自2017年3月1日起施行。
-/

/- 施行日。采用年月日整数编码，核对施行日与其前一日。仅按档案正文的起点核对，不推断现行效力或修订起点。 -/
def planningCommencement (day : Nat) : Bool :=
  decide (20170301 ≤ day)

theorem planningCommencementExamples : planningCommencement 20170301 = true ∧
    planningCommencement 20170228 = false := by decide

example : planningCommencement 20170301 = true := by decide
example : planningCommencement 20170228 = false := by decide

end LocalLaw.«山东省».«临沂市».«临沂市城乡规划条例»
