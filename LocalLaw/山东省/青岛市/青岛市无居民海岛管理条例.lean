import Std

/- 《青岛市无居民海岛管理条例》
青岛市人民代表大会常务委员会 · 索引公布日 2018-11-30，施行日 2018-11-30
https://flk.npc.gov.cn/detail?id=ff8080816eb1afb8016ebb313a057d3a
-/

namespace LocalLaw.«山东省».«青岛市».«青岛市无居民海岛管理条例»

/- 原文
第一条　为了加强无居民海岛管理，保护无居民海岛自然资源和生态环境，维护国家海洋权益和国防安全，根据有关法律、法规的规定，结合本市实际，制定本条例。
-/

/- 立法目的。加强无居民海岛管理并保护自然资源与生态环境属于立法目的。 -/
def islandManagementPurpose (improvesManagement protectsResourcesAndEnvironment : Bool) : Bool :=
  improvesManagement && protectsResourcesAndEnvironment
theorem islandManagementPurposeRule : islandManagementPurpose true false = false := by decide
example : islandManagementPurpose true true = true := by decide
example : islandManagementPurpose false true = false := by decide

/- 原文
第二条　本市管辖海域内无居民海岛的保护、利用和管理适用本条例。
国家对军事以及其他特殊用途的无居民海岛另有规定的，从其规定。
-/

/- 一般地域适用范围。本市管辖海域内无居民海岛属于本条例一般适用范围。 -/
def ordinaryIslandScope (withinMunicipalWaters uninhabitedIsland : Bool) : Bool :=
  withinMunicipalWaters && uninhabitedIsland
theorem ordinaryIslandScopeRule : ordinaryIslandScope true false = false := by decide
example : ordinaryIslandScope true true = true := by decide
example : ordinaryIslandScope false true = false := by decide

/- 原文
第五条　无居民海岛属于国家所有。本条例施行前，无居民海岛上的林地或者耕地已依法确定属于集体所有的，仍归集体所有。
-/

/- 既定集体所有权。施行前依法确定为集体所有的岛上林地或耕地仍归集体所有。 -/
def preservesCollectiveOwnership (forestOrCultivatedLand lawfullyCollectiveBeforeCommencement : Bool) : Bool :=
  forestOrCultivatedLand && lawfullyCollectiveBeforeCommencement
theorem preservesCollectiveOwnershipRule : preservesCollectiveOwnership true false = false := by decide
example : preservesCollectiveOwnership true true = true := by decide
example : preservesCollectiveOwnership false true = false := by decide

/- 原文
第六条　无居民海岛管理应当遵循统一规划、保护为主、限制利用的原则。
2.  规划与保护
-/

/- 管理原则。管理应同时遵循统一规划、保护为主和限制利用。 -/
def managementFollowsPrinciples (unifiedPlanning protectionFirst limitedUse : Bool) : Bool :=
  unifiedPlanning && protectionFirst && limitedUse
theorem managementFollowsPrinciplesRule : managementFollowsPrinciples true true false = false := by decide
example : managementFollowsPrinciples true true true = true := by decide
example : managementFollowsPrinciples false true true = false := by decide

/- 原文
第十条　禁止在无居民海岛从事下列活动：
（一）损坏或者擅自移动界碑、领海基点标志、观测台站、通讯导航和军事设施；
（二）擅自采石、挖海砂、采伐林木；
（三）擅自进行生产、建设、旅游等开发利用活动；
（四）烧山、烧荒、垦荒、炸鱼；
（五）弃置或者向周边海域倾倒固体废物，排放未按照规定处理的废水；
（六）捕猎、采拾鸟蛋、损毁鸟巢；
（七）法律、法规禁止的其他活动。
-/

/- 无居民海岛废物污染行为。弃置或倾倒固体废物、排放未按规定处理的废水均属禁止行为。 -/
def islandPollutionProhibited (discardsSolidWaste dischargesImproperlyTreatedWastewater : Bool) : Bool :=
  discardsSolidWaste || dischargesImproperlyTreatedWastewater
theorem islandPollutionProhibitedRule : islandPollutionProhibited true false = true := by decide
example : islandPollutionProhibited false true = true := by decide
example : islandPollutionProhibited false false = false := by decide

/- 原文
第十一条　在依法确定为开展旅游活动的可利用无居民海岛及其周边海域，不得从事生产性养殖活动;已经存在生产性养殖活动的，应当在编制可利用无居民海岛保护和利用规划中确定相应的污染防治措施。
禁止利用或者依托无居民海岛从事筑池养殖活动。本条例施行前已批准的筑池养殖项目，期满后不再批准续展期限，养殖设施和构筑物由原批准机关拆除。
-/

/- 旅游海岛生产性养殖。依法确定开展旅游活动的海岛及周边海域禁止生产性养殖。 -/
def commercialAquacultureProhibited (designatedTourismIslandOrWaters commercialAquaculture : Bool) : Bool :=
  designatedTourismIslandOrWaters && commercialAquaculture
theorem commercialAquacultureProhibitedRule : commercialAquacultureProhibited true false = false := by decide
example : commercialAquacultureProhibited true true = true := by decide
example : commercialAquacultureProhibited false true = false := by decide

/- 原文
第十四条　禁止开发具有珍稀物种和作为候鸟迁徙地的无居民海岛。禁止将外来物种引入无居民海岛。
严格限制在无居民海岛采集生物和非生物样本；因教学、科学研究确需采集的，应当报经海岛所在市、区（市）人民政府海洋主管部门批准。
-/

/- 确需采集非生物样本的审批。确有教学科研必要时，采集非生物样本仍须经海岛所在地海洋主管部门批准。 -/
def mayCollectNonbiologicalSample (necessaryForTeachingOrResearch approvedByLocalMarineDepartment : Bool) : Bool :=
  necessaryForTeachingOrResearch && approvedByLocalMarineDepartment
theorem mayCollectNonbiologicalSampleRule : mayCollectNonbiologicalSample true false = false := by decide
example : mayCollectNonbiologicalSample true true = true := by decide
example : mayCollectNonbiologicalSample false true = false := by decide

/- 原文
第十六条　对生态环境已受到破坏的无居民海岛，市海洋主管部门应当会同有关部门，拟定海岛生态修复方案，报市人民政府批准后组织实施。
3.  利用管理
-/

/- 生态修复方案实施程序。市海洋主管部门会同相关部门拟定方案，报市政府批准后组织实施。 -/
def mayImplementRestoration (jointPlanPrepared municipalGovernmentApproved : Bool) : Bool :=
  jointPlanPrepared && municipalGovernmentApproved
theorem mayImplementRestorationRule : mayImplementRestoration true false = false := by decide
example : mayImplementRestoration true true = true := by decide
example : mayImplementRestoration false true = false := by decide

/- 原文
第十九条　本条例施行前未经依法许可利用无居民海岛的项目，由海洋主管部门责令停止利用，限期自行拆除违法建筑和设施；逾期拒不拆除的，由海洋主管部门依法申请人民法院强制执行。
本条例施行前经依法许可利用无居民海岛的项目，符合无居民海岛保护与利用规划的，可以继续利用，但应当按照本条例规定补办有关手续；不符合无居民海岛保护与利用规划的，应当停止利用，原许可机关应当给予适当补偿（筑池养殖项目适用本条例第十一条第二款的规定）。
-/

/- 施行前既有许可的继续利用条件。施行前经许可且符合规划时，可以继续利用并须补办相关手续。 -/
def preexistingUseEligibleToContinue (lawfulPriorPermit conformsToPlan : Bool) : Bool :=
  lawfulPriorPermit && conformsToPlan
theorem preexistingUseEligibleToContinueRule : preexistingUseEligibleToContinue true false = false := by decide
example : preexistingUseEligibleToContinue true true = true := by decide
example : preexistingUseEligibleToContinue false true = false := by decide

/- 原文
第二十条　经许可利用无居民海岛的单位和个人，应当按照许可的用途和范围从事利用活动，严格按照有关保护与利用方案保护海岛自然资源与生态环境，接受海洋主管部门和其他有关行政管理部门的监督检查。
无居民海岛利用过程中产生的废弃物应当按照规定收集和处理，禁止在无居民海岛上弃置或者向周围海域倾倒。
4.  监督检查
-/

/- 许可的用途和范围。持证单位和个人利用海岛应同时符合许可用途与范围。 -/
def matchesIslandUsePermit (matchesPurpose withinPermittedScope : Bool) : Bool :=
  matchesPurpose && withinPermittedScope
theorem matchesIslandUsePermitRule : matchesIslandUsePermit true false = false := by decide
example : matchesIslandUsePermit true true = true := by decide
example : matchesIslandUsePermit false true = false := by decide

/- 原文
第三十五条　本条例自2009年1月1日起施行。
-/

/- 施行日。自2009年1月1日起施行，按档案日期验证起点及前一日。仅按档案正文的起点核对，不推断现行效力或修订起点。 -/
def effectiveIslandRules (day : Nat) : Bool :=
  decide (20090101 ≤ day)
theorem effectiveIslandRulesRule : effectiveIslandRules 20090101 = true := by decide
example : effectiveIslandRules 20090101 = true := by decide
example : effectiveIslandRules 20081231 = false := by decide

end LocalLaw.«山东省».«青岛市».«青岛市无居民海岛管理条例»
