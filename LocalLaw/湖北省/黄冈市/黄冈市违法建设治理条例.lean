import Std

/- 《黄冈市违法建设治理条例》
黄冈市人民代表大会常务委员会 · 索引公布日 2018-02-01，施行日 2018-04-01
https://flk.npc.gov.cn/detail?id=2c90e5b9617a3e490161d18c5c370958
-/

namespace LocalLaw.«湖北省».«黄冈市».«黄冈市违法建设治理条例»

/- 原文
第三条　本条例所称违法建设，是指违反城乡规划有关法律法规规定的下列情形：
（一）未取得建设工程规划许可证或者未按照建设工程规划许可证的规定进行建设的;
（二）未取得乡村建设规划许可证或者未按照乡村建设规划许可证的规定进行建设的;
（三）未经批准进行临时建设或者未按照批准内容进行临时建设的;
（四）临时建(构)筑物超过批准期限不拆除的;
（五）其他违反城乡规划管理规定的。
建(构)筑物违反城乡规划的事实持续存在的，属于违法建设的继续状态。
-/

/- 建设工程规划许可证。建设违反城乡规划规定且缺少建设工程规划许可证或未遵守许可证规定的，属于第一项违法建设。 -/
def unlawfulProjectPermitCase (violatesPlanning hasPermit followsPermit : Bool) : Bool :=
  violatesPlanning && (!hasPermit || !followsPermit)

theorem unlawfulProjectPermitCaseRule : unlawfulProjectPermitCase true true false = true := by decide

example : unlawfulProjectPermitCase true true false = true := by decide
example : unlawfulProjectPermitCase true true true = false := by decide

/- 原文
第四条　治理违法建设实行属地管理、源头管控、分级负责、及时查处、部门联动的原则。
-/

/- 治理违法建设原则。治理遵循属地管理、源头管控、分级负责、及时查处及部门联动五项原则。 -/
def combinesGovernancePrinciples (territorial sourceControl graded timely coordinated : Bool) : Bool :=
  territorial && sourceControl && graded && timely && coordinated

theorem combinesGovernancePrinciplesRule : combinesGovernancePrinciples true true true true true = true := by decide

example : combinesGovernancePrinciples true true true true true = true := by decide
example : combinesGovernancePrinciples true true true true false = false := by decide

/- 原文
第十二条　市、县(市、区)人民政府有关部门按照下列分工，履行违法建设治理工作职责：
（一）城乡规划部门对符合条件的建设工程规划许可申请，应当及时予以许可，并加强对城乡规划实施情况的监督检查，严格建设工程验线和规划核实，对违法建设工程，不得通过规划核实;
（二）住房和城乡建设部门对未依法取得建设工程规划许可证的建设工程，不得核发建设工程施工许可证;对违法建设工程，不得通过综合竣工验收备案;
（三）房地产管理部门对出租房屋严格登记备案审查，发现违法的建(构)筑物出租的，及时移交查处机关;
（四）不动产登记机构对经查处机关依法认定属违法建设的不动产，不得办理登记、变更、转移、抵押手续;
（五）公安机关负责查处在违法建设治理中妨碍执行公务、扰乱社会治安秩序等违法行为;
（六）其他有关部门按照各自职责做好违法建设治理相关工作。
-/

/- 施工许可证核发限制。住建部门对未依法取得建设工程规划许可证的工程不得核发施工许可证。 -/
def mustWithholdConstructionPermit (projectUnderReview lawfulPlanningPermit : Bool) : Bool :=
  projectUnderReview && !lawfulPlanningPermit

theorem mustWithholdConstructionPermitRule : mustWithholdConstructionPermit true false = true := by decide

example : mustWithholdConstructionPermit true false = true := by decide
example : mustWithholdConstructionPermit true true = false := by decide

/- 原文
第十三条　下列组织和单位应当履行相应义务：
（一）村(居)民委员会、业主委员会在本区域内发现违法建设的，应当予以劝阻并及时报告查处机关;
（二）物业服务企业应当在其物业管理区域内巡查，发现违法建设的，及时制止并向查处机关报告，协助查处工作；
（三）建设项目施工单位及个人不得承接违法建设项目施工。
-/

/- 委员会发现违法建设的报告义务。村居委会或业主委员会在本区域发现违法建设应及时报告查处机关。 -/
def committeeMustReport (qualifyingCommittee ownArea discoversIllegalConstruction : Bool) : Bool :=
  qualifyingCommittee && ownArea && discoversIllegalConstruction

theorem committeeMustReportRule : committeeMustReport true true true = true := by decide

example : committeeMustReport true true true = true := by decide
example : committeeMustReport true false true = false := by decide

/- 原文
第十九条　查处机关查处正在建设的违法建设的，应当书面责令当事人停止建设或者限期改正，当事人拒不停止建设的或者逾期不改正的，由市、县（市、区）、乡（镇）人民政府组织有关部门依法采取查封施工现场、强制拆除等措施。
-/

/- 责令停止建设或限期改正的形式。查处机关查处正在建设的违法建设时，应书面责令停止建设或限期改正。 -/
def mustIssueWrittenOrder (authorityHandling illegalConstruction ongoing : Bool) : Bool :=
  authorityHandling && illegalConstruction && ongoing

theorem mustIssueWrittenOrderRule : mustIssueWrittenOrder true true true = true := by decide

example : mustIssueWrittenOrder true true true = true := by decide
example : mustIssueWrittenOrder true true false = false := by decide

/- 原文
第二十九条　违反本条例规定，有下列情形之一的，由有权机关对单位责令改正，通报批评;情节严重的，依法对直接负责的主管人员和其他直接责任人员给予相应处分：
（一）巡查责任单位不履行巡查职责，对违法建设不及时劝阻、制止和报告的;
（二）查处机关发现违法建设或者接到违法建设投诉、举报，不依法及时处理的;
（三）城乡规划部门对违法建设项目通过规划核实的；
（四）住房和城乡建设部门对违法建设项目通过验收备案的;
（五）不动产登记机构对依法认定附有违法建设的不动产办理登记、变更、转移、抵押手续的;
（六）房地产管理部门未依法履行对出租房屋备案审查监管职责的;
（七）公安机关对在违法建设治理中妨碍执行公务、扰乱社会治安秩序等违法行为查处不力的;
（八）其他相关监管部门在违法建设治理中未履行协助义务的;
（九）在违法建设治理中的其他违法行为。
-/

/- 违规通过规划核实的处理。城乡规划部门对违法建设项目通过规划核实的，有权机关对单位责令改正并通报批评。 -/
def mustCorrectAndCriticizePlanningUnit (illegalProject approvedVerification : Bool) : Bool :=
  illegalProject && approvedVerification

theorem mustCorrectAndCriticizePlanningUnitRule : mustCorrectAndCriticizePlanningUnit true true = true := by decide

example : mustCorrectAndCriticizePlanningUnit true true = true := by decide
example : mustCorrectAndCriticizePlanningUnit true false = false := by decide

end LocalLaw.«湖北省».«黄冈市».«黄冈市违法建设治理条例»
