import Std

/- 《石家庄市城市更新条例》
石家庄市人民代表大会常务委员会 · 索引公布日 2023-12-02，施行日 2023-12-31
https://flk.npc.gov.cn/detail?id=ff8081818c24df58018ca51452b2528c
-/

namespace LocalLaw.«河北省».«石家庄市».«石家庄市城市更新条例»

/- 原文
第十二条　市、县（市）城市更新部门或者工作机构会同有关部门编制更新单元策划方案，经城市更新专家委员会论证后，报本级人民政府批准。
更新单元策划方案以城市更新规划为指引，综合考虑未来发展定位、存量更新资源、公共要素配置、空间布局等因素，确定更新总量控制、规划调整建议、更新项目划定等相关内容。
更新单元作为具备城市更新价值相对成片的区域，可以包含一个或者多个更新项目。
-/

/- 第一款策划方案报批。市、县（市）城市更新部门或者工作机构会同有关部门编制，并经城市更新专家委员会论证后，报本级人民政府批准 -/
def readyForPlanSubmission (jointlyPrepared expertCommitteeReviewed : Bool) : Bool :=
  jointlyPrepared && expertCommitteeReviewed

theorem noSubmissionBeforeExpertReview (jointlyPrepared : Bool) :
    readyForPlanSubmission jointlyPrepared false = false := by
  simp [readyForPlanSubmission]

example : readyForPlanSubmission true true = true := by decide
example : readyForPlanSubmission false true = false := by decide

/- 原文
第二十条　更新项目实施主体应当在项目建设完成后组织竣工验收。对于需要无偿移交的基础设施和公共服务设施等，更新项目实施主体应当做好移交工作。
-/

/- 项目实施主体验收及移交义务。项目建设完成触发组织竣工验收义务；对需要无偿移交的基础设施和公共服务设施等，应做好移交工作 -/
def projectDuties (constructionCompleted facilityRequiresFreeTransfer : Bool) : Bool × Bool :=
  (constructionCompleted, facilityRequiresFreeTransfer)

theorem completedProjectWithFreeTransfer_requiresBoth :
    projectDuties true true = (true, true) := by decide

example : projectDuties true false = (true, false) := by decide
example : projectDuties false false = (false, false) := by decide

end LocalLaw.«河北省».«石家庄市».«石家庄市城市更新条例»


/- 《石家庄市城市更新条例》
石家庄市人民代表大会常务委员会 · 索引公布日 2023-12-02，施行日 2023-12-31
https://flk.npc.gov.cn/detail?id=ff8081818c24df58018ca51452b2528c
-/

namespace LocalLaw.«河北省».«石家庄市».«石家庄市城市更新条例».Extra44

/- 原文
第四十四条　石家庄高新技术产业开发区、石家庄经济技术开发区、井陉矿区的城市更新工作，参照本条例对县（市）的相关规定执行。
-/

/- 列举地区参照县市规定。高新区经开区及井陉矿区城市更新参照县市规定 -/
def urbanRenewalComparableCountyRules (highTechZone economicDevelopmentZone jingxingMiningDistrict urbanRenewalWork : Bool) : Bool :=
  (highTechZone || economicDevelopmentZone || jingxingMiningDistrict) && urbanRenewalWork

theorem urbanRenewalComparableCountyRulesBoundary :
    urbanRenewalComparableCountyRules true true true true = true ∧ urbanRenewalComparableCountyRules true true true false = false := by decide

example : urbanRenewalComparableCountyRules true true true true = true := by decide
example : urbanRenewalComparableCountyRules true true true false = false := by decide

end LocalLaw.«河北省».«石家庄市».«石家庄市城市更新条例».Extra44
