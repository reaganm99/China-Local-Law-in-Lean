import Std
import LocalLaw.Calendar

/-!
《浙江省温州生态园保护管理条例》
2006年11月30日通过，按2026年7月31日修改决定第四部分整理。原始快照正文错配，未据其翻译。第七、十、十四、十六条有修正，原第二十八条删除，原第二十九条前移。下列引文为定位关键词，规则说明限于翻译的分支。
原公布文本 https://zjjcmspublic.oss-cn-hangzhou-zwynet-d01-a.internet.cloud.zj.gov.cn/jcms_files/jcms1/web3096/site/attach/0/959c33b0fa4b45dcba1a7f0015e789ba.pdf#page=1
修改决定 https://zjrb.zjol.com.cn/html/2026-09/03/content_3928383.htm?div=-1
条号按修改决定整理，未获重新公布的整合文本逐字核校。引文仅作检索锚点。
布尔量由调用人依据对应条款及实际情况提供。只判断列出的分支，未据此判断总体合规性或现行效力。
-/

namespace LocalLaw.«浙江省».«温州生态园»

/- 原文 · 浙江政报原文
第一条（关键词节选）　……生态安全……
-/
-- 立法目的中的环境改善、安全维护和持续发展。
def branch_park_1 (environmentQuality ecologicalSafety sustainability : Bool) : Bool :=
  environmentQuality && (ecologicalSafety && sustainability)

theorem rule_park_1 (environmentQuality ecologicalSafety sustainability : Bool) :
    branch_park_1 environmentQuality ecologicalSafety sustainability = true ↔
      environmentQuality = true ∧ (ecologicalSafety = true ∧ sustainability = true) := by
  simp [branch_park_1]
example : branch_park_1 true true true = true := by decide
example : branch_park_1 false true true = false := by decide
example : branch_park_1 true false true = false := by decide
example : branch_park_1 true true false = false := by decide

/- 原文 · 浙江政报原文
第二条（关键词节选）　……规划……
-/
-- 地点须按经批准的总体规划核定。判断该地点的工作是否属于四类事项之一。
def branch_park_2 (insideBoundary planning protection development management : Bool) : Bool :=
  insideBoundary && (planning || (protection || (development || management)))

theorem rule_park_2 (insideBoundary planning protection development management : Bool) :
    branch_park_2 insideBoundary planning protection development management = true ↔
      insideBoundary = true ∧ (planning = true ∨ (protection = true ∨ (development = true ∨ management = true))) := by
  simp [branch_park_2]
example : branch_park_2 true false false false true = true := by decide
example : branch_park_2 false false false false true = false := by decide
example : branch_park_2 true true false false false = true := by decide
example : branch_park_2 true false false false false = false := by decide
example : branch_park_2 true false true false false = true := by decide
example : branch_park_2 true false false true false = true := by decide

/- 原文 · 浙江政报原文
第三条（关键词节选）　……发展规划……
-/
-- 将园区规划等事项纳入温州市经济社会发展规划，其他原则另核。
def branch_park_3 (parkFunctions cityEconomicPlan citySocialPlan : Bool) : Bool :=
  parkFunctions && (cityEconomicPlan && citySocialPlan)

theorem rule_park_3 (parkFunctions cityEconomicPlan citySocialPlan : Bool) :
    branch_park_3 parkFunctions cityEconomicPlan citySocialPlan = true ↔
      parkFunctions = true ∧ (cityEconomicPlan = true ∧ citySocialPlan = true) := by
  simp [branch_park_3]
example : branch_park_3 true true true = true := by decide
example : branch_park_3 false true true = false := by decide
example : branch_park_3 true false true = false := by decide
example : branch_park_3 true true false = false := by decide

/- 原文 · 浙江政报原文
第四条（关键词节选）　……财政预算……
-/
-- 列举四类工作所需费用纳入政府预算。
def branch_park_4 (planningCost protectionCost buildingCost managementCost budgeted : Bool) : Bool :=
  (planningCost || (protectionCost || (buildingCost || managementCost))) && budgeted

theorem rule_park_4 (planningCost protectionCost buildingCost managementCost budgeted : Bool) :
    branch_park_4 planningCost protectionCost buildingCost managementCost budgeted = true ↔
      (planningCost = true ∨ (protectionCost = true ∨ (buildingCost = true ∨ managementCost = true))) ∧ budgeted = true := by
  simp [branch_park_4]
example : branch_park_4 true false false false true = true := by decide
example : branch_park_4 false false false false true = false := by decide
example : branch_park_4 false true false false true = true := by decide
example : branch_park_4 false false true false true = true := by decide
example : branch_park_4 false false false true true = true := by decide
example : branch_park_4 false false false true false = false := by decide

/- 原文 · 浙江政报原文
第五条（关键词节选）　……奖励……
-/
-- 保护成效显著时由政府奖励单位或个人。
def branch_park_5 (entity individual outstandingProtection govtReward : Bool) : Bool :=
  (entity || individual) && (outstandingProtection && govtReward)

theorem rule_park_5 (entity individual outstandingProtection govtReward : Bool) :
    branch_park_5 entity individual outstandingProtection govtReward = true ↔
      (entity = true ∨ individual = true) ∧ (outstandingProtection = true ∧ govtReward = true) := by
  simp [branch_park_5]
example : branch_park_5 true false true true = true := by decide
example : branch_park_5 false false true true = false := by decide
example : branch_park_5 false true true true = true := by decide
example : branch_park_5 false true false true = false := by decide
example : branch_park_5 false true true false = false := by decide

/- 原文 · 浙江政报原文
第六条（关键词节选）　……监督……
-/
-- 管委会对相关部门园区工作的监督和协调职责。
def branch_park_6 (committee relevantDepartments oversight coordination : Bool) : Bool :=
  committee && (relevantDepartments && (oversight && coordination))

theorem rule_park_6 (committee relevantDepartments oversight coordination : Bool) :
    branch_park_6 committee relevantDepartments oversight coordination = true ↔
      committee = true ∧ (relevantDepartments = true ∧ (oversight = true ∧ coordination = true)) := by
  simp [branch_park_6]
example : branch_park_6 true true true true = true := by decide
example : branch_park_6 false true true true = false := by decide
example : branch_park_6 true false true true = false := by decide
example : branch_park_6 true true false true = false := by decide
example : branch_park_6 true true true false = false := by decide

/- 原文 · 修正决定第四部分
第七条（关键词节选）　……市场监督管理……
-/
-- 修正后所列市级部门经市政府或相应权限部门批准可在园区设置派出机构。
def branch_park_7 (listedMunicipalDept cityApproval competentApproval : Bool) : Bool :=
  listedMunicipalDept && (cityApproval || competentApproval)

theorem rule_park_7 (listedMunicipalDept cityApproval competentApproval : Bool) :
    branch_park_7 listedMunicipalDept cityApproval competentApproval = true ↔
      listedMunicipalDept = true ∧ (cityApproval = true ∨ competentApproval = true) := by
  simp [branch_park_7]
example : branch_park_7 true false true = true := by decide
example : branch_park_7 false false true = false := by decide
example : branch_park_7 true true false = true := by decide
example : branch_park_7 true false false = false := by decide

/- 原文 · 浙江政报原文
第八条（关键词节选）　……批准……
-/
-- 管委会设立管理机构的市政府批准前提与组织原则，不推定必须设立。
def branch_park_8 (committee cityApproval streamlined unified efficient : Bool) : Bool :=
  committee && (cityApproval && (streamlined && (unified && efficient)))

theorem rule_park_8 (committee cityApproval streamlined unified efficient : Bool) :
    branch_park_8 committee cityApproval streamlined unified efficient = true ↔
      committee = true ∧ (cityApproval = true ∧ (streamlined = true ∧ (unified = true ∧ efficient = true))) := by
  simp [branch_park_8]
example : branch_park_8 true true true true true = true := by decide
example : branch_park_8 false true true true true = false := by decide
example : branch_park_8 true false true true true = false := by decide
example : branch_park_8 true true false true true = false := by decide
example : branch_park_8 true true true false true = false := by decide
example : branch_park_8 true true true true false = false := by decide

/- 原文 · 浙江政报原文
第九条（关键词节选）　……审查同意……
-/
-- 市政府组织编制、经市级有关立法部门审查同意再报省政府批准，顺序须另有记录。
def branch_park_9 (cityDraft cityReview provincialApproval ordered : Bool) : Bool :=
  cityDraft && (cityReview && (provincialApproval && ordered))

theorem rule_park_9 (cityDraft cityReview provincialApproval ordered : Bool) :
    branch_park_9 cityDraft cityReview provincialApproval ordered = true ↔
      cityDraft = true ∧ (cityReview = true ∧ (provincialApproval = true ∧ ordered = true)) := by
  simp [branch_park_9]
example : branch_park_9 true true true true = true := by decide
example : branch_park_9 false true true true = false := by decide
example : branch_park_9 true false true true = false := by decide
example : branch_park_9 true true false true = false := by decide
example : branch_park_9 true true true false = false := by decide

/- 原文 · 修正决定第四部分
第十条（关键词节选）　……温州市国土空间总体规划……
-/
-- 采用修正后第一项，园区总体规划须同时符合本市经济社会发展规划与空间规划。
def branch_park_10 (economicSocialPlan spatialMasterPlan : Bool) : Bool :=
  economicSocialPlan && spatialMasterPlan

theorem rule_park_10 (economicSocialPlan spatialMasterPlan : Bool) :
    branch_park_10 economicSocialPlan spatialMasterPlan = true ↔
      economicSocialPlan = true ∧ spatialMasterPlan = true := by
  simp [branch_park_10]
example : branch_park_10 true true = true := by decide
example : branch_park_10 false true = false := by decide
example : branch_park_10 true false = false := by decide

/- 原文 · 浙江政报原文
第十一条（关键词节选）　……备案……
-/
-- 两类规划由管委会依总规组织编制，报市政府批准实施并报市级有关立法部门备案。
def branch_park_11 (detailed specialPlan committeeDraft followsMaster cityApproval cityFiling : Bool) : Bool :=
  (detailed || specialPlan) && (committeeDraft && (followsMaster && (cityApproval && cityFiling)))

theorem rule_park_11 (detailed specialPlan committeeDraft followsMaster cityApproval cityFiling : Bool) :
    branch_park_11 detailed specialPlan committeeDraft followsMaster cityApproval cityFiling = true ↔
      (detailed = true ∨ specialPlan = true) ∧ (committeeDraft = true ∧ (followsMaster = true ∧ (cityApproval = true ∧ cityFiling = true))) := by
  simp [branch_park_11]
example : branch_park_11 true false true true true true = true := by decide
example : branch_park_11 false false true true true true = false := by decide
example : branch_park_11 false true true true true true = true := by decide
example : branch_park_11 false true false true true true = false := by decide
example : branch_park_11 false true true false true true = false := by decide
example : branch_park_11 false true true true false true = false := by decide
example : branch_park_11 false true true true true false = false := by decide

/- 原文 · 浙江政报原文
第十二条（关键词节选）　……原审批程序……
-/
-- 保护管理确需修改规划时按原有程序报批。
def branch_park_12 (protectionNeed amendmentNecessary originalProcedure : Bool) : Bool :=
  protectionNeed && (amendmentNecessary && originalProcedure)

theorem rule_park_12 (protectionNeed amendmentNecessary originalProcedure : Bool) :
    branch_park_12 protectionNeed amendmentNecessary originalProcedure = true ↔
      protectionNeed = true ∧ (amendmentNecessary = true ∧ originalProcedure = true) := by
  simp [branch_park_12]
example : branch_park_12 true true true = true := by decide
example : branch_park_12 false true true = false := by decide
example : branch_park_12 true false true = false := by decide
example : branch_park_12 true true false = false := by decide

/- 原文 · 浙江政报原文
第十三条（关键词节选）　……科学论证……
-/
-- 编制或修订三类规划时听取意见且进行论证。
def branch_park_13 (draft revise listedPlan consultViews scientificReview : Bool) : Bool :=
  (draft || revise) && (listedPlan && (consultViews && scientificReview))

theorem rule_park_13 (draft revise listedPlan consultViews scientificReview : Bool) :
    branch_park_13 draft revise listedPlan consultViews scientificReview = true ↔
      (draft = true ∨ revise = true) ∧ (listedPlan = true ∧ (consultViews = true ∧ scientificReview = true)) := by
  simp [branch_park_13]
example : branch_park_13 true false true true true = true := by decide
example : branch_park_13 false false true true true = false := by decide
example : branch_park_13 false true true true true = true := by decide
example : branch_park_13 false true false true true = false := by decide
example : branch_park_13 false true true false true = false := by decide
example : branch_park_13 false true true true false = false := by decide

/- 原文 · 修正决定第四部分
第十四条（关键词节选）　……生态环境影响评价……
-/
-- 按修正后第二款，相关部门办理列举审批或核发事项前征求管委会意见。
def branch_park_14 (evaluationApproval sitingOpinion landPlanningPermit consultCommitteeBefore : Bool) : Bool :=
  (evaluationApproval || (sitingOpinion || landPlanningPermit)) && consultCommitteeBefore

theorem rule_park_14 (evaluationApproval sitingOpinion landPlanningPermit consultCommitteeBefore : Bool) :
    branch_park_14 evaluationApproval sitingOpinion landPlanningPermit consultCommitteeBefore = true ↔
      (evaluationApproval = true ∨ (sitingOpinion = true ∨ landPlanningPermit = true)) ∧ consultCommitteeBefore = true := by
  simp [branch_park_14]
example : branch_park_14 true false false true = true := by decide
example : branch_park_14 false false false true = false := by decide
example : branch_park_14 false true false true = true := by decide
example : branch_park_14 false false true true = true := by decide
example : branch_park_14 false false true false = false := by decide

/- 原文 · 浙江政报原文
第十五条（关键词节选）　……基础设施……
-/
-- 管委会和相关部门依规划推进基础设施管理与综合整治。
def branch_park_15 (jointWork followsPlan infrastructureManagement environmentalRemediation : Bool) : Bool :=
  jointWork && (followsPlan && (infrastructureManagement && environmentalRemediation))

theorem rule_park_15 (jointWork followsPlan infrastructureManagement environmentalRemediation : Bool) :
    branch_park_15 jointWork followsPlan infrastructureManagement environmentalRemediation = true ↔
      jointWork = true ∧ (followsPlan = true ∧ (infrastructureManagement = true ∧ environmentalRemediation = true)) := by
  simp [branch_park_15]
example : branch_park_15 true true true true = true := by decide
example : branch_park_15 false true true true = false := by decide
example : branch_park_15 true false true true = false := by decide
example : branch_park_15 true true false true = false := by decide
example : branch_park_15 true true true false = false := by decide

/- 原文 · 修正决定第四部分
第十六条（关键词节选）　……公共利益……
-/
-- 依修正后第二款，公共利益需要且依法征收列举财产时保障被征收人权益。补偿安置办法另核。
def branch_park_16 (publicInterest lawfulExpropriation collectiveLand premises otherRealty rightsProtected : Bool) : Bool :=
  publicInterest && (lawfulExpropriation && ((collectiveLand || (premises || otherRealty)) && rightsProtected))

theorem rule_park_16 (publicInterest lawfulExpropriation collectiveLand premises otherRealty rightsProtected : Bool) :
    branch_park_16 publicInterest lawfulExpropriation collectiveLand premises otherRealty rightsProtected = true ↔
      publicInterest = true ∧ (lawfulExpropriation = true ∧ ((collectiveLand = true ∨ (premises = true ∨ otherRealty = true)) ∧ rightsProtected = true)) := by
  simp [branch_park_16]
example : branch_park_16 true true false false true true = true := by decide
example : branch_park_16 false true false false true true = false := by decide
example : branch_park_16 true false false false true true = false := by decide
example : branch_park_16 true true true false false true = true := by decide
example : branch_park_16 true true false false false true = false := by decide
example : branch_park_16 true true false true false true = true := by decide
example : branch_park_16 true true false false true false = false := by decide

/- 原文 · 浙江政报原文
第十七条（关键词节选）　……工业项目……
-/
-- 仅检查园内工业项目新增、改建或扩建的禁止分支，既存企业处置另核。
def branch_park_17 (inPark industrial newProject alteration expansion : Bool) : Bool :=
  inPark && (industrial && (newProject || (alteration || expansion)))

theorem rule_park_17 (inPark industrial newProject alteration expansion : Bool) :
    branch_park_17 inPark industrial newProject alteration expansion = true ↔
      inPark = true ∧ (industrial = true ∧ (newProject = true ∨ (alteration = true ∨ expansion = true))) := by
  simp [branch_park_17]
example : branch_park_17 true true false false true = true := by decide
example : branch_park_17 false true false false true = false := by decide
example : branch_park_17 true false false false true = false := by decide
example : branch_park_17 true true true false false = true := by decide
example : branch_park_17 true true false false false = false := by decide
example : branch_park_17 true true false true false = true := by decide

/- 原文 · 浙江政报原文
第十八条（关键词节选）　……私墓……
-/
-- 私墓建设及改扩建的禁止分支，生态墓地和已存墓地另核。
def branch_park_18 (inPark privateTomb newTomb alteration expansion : Bool) : Bool :=
  inPark && (privateTomb && (newTomb || (alteration || expansion)))

theorem rule_park_18 (inPark privateTomb newTomb alteration expansion : Bool) :
    branch_park_18 inPark privateTomb newTomb alteration expansion = true ↔
      inPark = true ∧ (privateTomb = true ∧ (newTomb = true ∨ (alteration = true ∨ expansion = true))) := by
  simp [branch_park_18]
example : branch_park_18 true true false false true = true := by decide
example : branch_park_18 false true false false true = false := by decide
example : branch_park_18 true false false false true = false := by decide
example : branch_park_18 true true true false false = true := by decide
example : branch_park_18 true true false false false = false := by decide
example : branch_park_18 true true false true false = true := by decide

/- 原文 · 浙江政报原文
第十九条（关键词节选）　……严格保护……
-/
-- 对园内列举的自然或人文景观按规划实施保护。
def branch_park_19 (inPark naturalFeature culturalFeature followsPlan protectionApplied : Bool) : Bool :=
  inPark && ((naturalFeature || culturalFeature) && (followsPlan && protectionApplied))

theorem rule_park_19 (inPark naturalFeature culturalFeature followsPlan protectionApplied : Bool) :
    branch_park_19 inPark naturalFeature culturalFeature followsPlan protectionApplied = true ↔
      inPark = true ∧ ((naturalFeature = true ∨ culturalFeature = true) ∧ (followsPlan = true ∧ protectionApplied = true)) := by
  simp [branch_park_19]
example : branch_park_19 true false true true true = true := by decide
example : branch_park_19 false false true true true = false := by decide
example : branch_park_19 true true false true true = true := by decide
example : branch_park_19 true false false true true = false := by decide
example : branch_park_19 true false true false true = false := by decide
example : branch_park_19 true false true true false = false := by decide

/- 原文 · 浙江政报原文
第二十条（关键词节选）　……非指定地点……
-/
-- 第六项，园区内在指定场所以外倾倒或堆放垃圾的禁止行为。
def branch_park_20 (inPark dumping piling garbage designatedPlace : Bool) : Bool :=
  inPark && ((dumping || piling) && (garbage && !designatedPlace))

theorem rule_park_20 (inPark dumping piling garbage designatedPlace : Bool) :
    branch_park_20 inPark dumping piling garbage designatedPlace = true ↔
      inPark = true ∧ ((dumping = true ∨ piling = true) ∧ (garbage = true ∧ designatedPlace = false)) := by
  simp [branch_park_20]
example : branch_park_20 true false true true false = true := by decide
example : branch_park_20 false false true true false = false := by decide
example : branch_park_20 true true false true false = true := by decide
example : branch_park_20 true false false true false = false := by decide
example : branch_park_20 true false true false false = false := by decide
example : branch_park_20 true false true true true = false := by decide

/- 原文 · 浙江政报原文
第二十一条（关键词节选）　……公示……
-/
-- 符合列明对象和价值要求且未列入文保时，核对园区名录登记与公示。
def branch_park_21 (eligibleObject heritageListed qualifyingValue registered publicNotice : Bool) : Bool :=
  eligibleObject && (!heritageListed && (qualifyingValue && (registered && publicNotice)))

theorem rule_park_21 (eligibleObject heritageListed qualifyingValue registered publicNotice : Bool) :
    branch_park_21 eligibleObject heritageListed qualifyingValue registered publicNotice = true ↔
      eligibleObject = true ∧ (heritageListed = false ∧ (qualifyingValue = true ∧ (registered = true ∧ publicNotice = true))) := by
  simp [branch_park_21]
example : branch_park_21 true false true true true = true := by decide
example : branch_park_21 false false true true true = false := by decide
example : branch_park_21 true true true true true = false := by decide
example : branch_park_21 true false false true true = false := by decide
example : branch_park_21 true false true false true = false := by decide
example : branch_park_21 true false true true false = false := by decide

/- 原文 · 浙江政报原文
第二十二条（关键词节选）　……服务设施……
-/
-- 管委会会同有关部门建立管理制度、加强游览管理并逐步完善服务设施。
def branch_park_22 (jointWork safetySystem visitorManagement progressiveFacilities : Bool) : Bool :=
  jointWork && (safetySystem && (visitorManagement && progressiveFacilities))

theorem rule_park_22 (jointWork safetySystem visitorManagement progressiveFacilities : Bool) :
    branch_park_22 jointWork safetySystem visitorManagement progressiveFacilities = true ↔
      jointWork = true ∧ (safetySystem = true ∧ (visitorManagement = true ∧ progressiveFacilities = true)) := by
  simp [branch_park_22]
example : branch_park_22 true true true true = true := by decide
example : branch_park_22 false true true true = false := by decide
example : branch_park_22 true false true true = false := by decide
example : branch_park_22 true true false true = false := by decide
example : branch_park_22 true true true false = false := by decide

/- 原文 · 浙江政报原文
第二十三条（关键词节选）　……监督管理……
-/
-- 管委会会同有关部门监督园区内生产或经营活动。
def branch_park_23 (jointWork inPark production operation supervised : Bool) : Bool :=
  jointWork && (inPark && ((production || operation) && supervised))

theorem rule_park_23 (jointWork inPark production operation supervised : Bool) :
    branch_park_23 jointWork inPark production operation supervised = true ↔
      jointWork = true ∧ (inPark = true ∧ ((production = true ∨ operation = true) ∧ supervised = true)) := by
  simp [branch_park_23]
example : branch_park_23 true true false true true = true := by decide
example : branch_park_23 false true false true true = false := by decide
example : branch_park_23 true false false true true = false := by decide
example : branch_park_23 true true true false true = true := by decide
example : branch_park_23 true true false false true = false := by decide
example : branch_park_23 true true false true false = false := by decide

/- 原文 · 浙江政报原文
第二十四条（关键词节选）　……责任制……
-/
-- 管委会配合所列属地政府组织有关方面建立防火组织和制度，分区并落实责任。
def branch_park_24 (localCooperation fireOrganization fireSystem zoning responsibilities : Bool) : Bool :=
  localCooperation && (fireOrganization && (fireSystem && (zoning && responsibilities)))

theorem rule_park_24 (localCooperation fireOrganization fireSystem zoning responsibilities : Bool) :
    branch_park_24 localCooperation fireOrganization fireSystem zoning responsibilities = true ↔
      localCooperation = true ∧ (fireOrganization = true ∧ (fireSystem = true ∧ (zoning = true ∧ responsibilities = true))) := by
  simp [branch_park_24]
example : branch_park_24 true true true true true = true := by decide
example : branch_park_24 false true true true true = false := by decide
example : branch_park_24 true false true true true = false := by decide
example : branch_park_24 true true false true true = false := by decide
example : branch_park_24 true true true false true = false := by decide
example : branch_park_24 true true true true false = false := by decide

/- 原文 · 浙江政报原文
第二十五条（关键词节选）　……专项资金……
-/
-- 市政府设立生态补偿专款并制定筹集、使用和管理办法。
def branch_park_25 (municipalGovt fundEstablished collectionRules useRules managementRules : Bool) : Bool :=
  municipalGovt && (fundEstablished && (collectionRules && (useRules && managementRules)))

theorem rule_park_25 (municipalGovt fundEstablished collectionRules useRules managementRules : Bool) :
    branch_park_25 municipalGovt fundEstablished collectionRules useRules managementRules = true ↔
      municipalGovt = true ∧ (fundEstablished = true ∧ (collectionRules = true ∧ (useRules = true ∧ managementRules = true))) := by
  simp [branch_park_25]
example : branch_park_25 true true true true true = true := by decide
example : branch_park_25 false true true true true = false := by decide
example : branch_park_25 true false true true true = false := by decide
example : branch_park_25 true true false true true = false := by decide
example : branch_park_25 true true true false true = false := by decide
example : branch_park_25 true true true true false = false := by decide

/- 原文 · 浙江政报原文
第二十六条（关键词节选）　……委托……
-/
-- 仅取十七条、二十条和二十一条第一款转引，核对主管部门或其委托的管委会所属执法机构。其他情形另核。
def branch_park_26 (inPark art17 art20 art21first adminDept entrustedAgency : Bool) : Bool :=
  inPark && ((art17 || (art20 || art21first)) && (adminDept || entrustedAgency))

theorem rule_park_26 (inPark art17 art20 art21first adminDept entrustedAgency : Bool) :
    branch_park_26 inPark art17 art20 art21first adminDept entrustedAgency = true ↔
      inPark = true ∧ ((art17 = true ∨ (art20 = true ∨ art21first = true)) ∧ (adminDept = true ∨ entrustedAgency = true)) := by
  simp [branch_park_26]
example : branch_park_26 true false false true false true = true := by decide
example : branch_park_26 false false false true false true = false := by decide
example : branch_park_26 true true false false false true = true := by decide
example : branch_park_26 true false false false false true = false := by decide
example : branch_park_26 true false true false false true = true := by decide
example : branch_park_26 true false false true true false = true := by decide
example : branch_park_26 true false false true false false = false := by decide

/- 原文 · 浙江政报原文
第二十七条（关键词节选）　……玩忽职守……
-/
-- 管理工作中所列失职行为及有责任主管人员、直接责任人员的处分分支。
def branch_park_27 (managementWork abuse neglect favoritism liableSupervisor directlyLiable : Bool) : Bool :=
  managementWork && ((abuse || (neglect || favoritism)) && (liableSupervisor || directlyLiable))

theorem rule_park_27 (managementWork abuse neglect favoritism liableSupervisor directlyLiable : Bool) :
    branch_park_27 managementWork abuse neglect favoritism liableSupervisor directlyLiable = true ↔
      managementWork = true ∧ ((abuse = true ∨ (neglect = true ∨ favoritism = true)) ∧ (liableSupervisor = true ∨ directlyLiable = true)) := by
  simp [branch_park_27]
example : branch_park_27 true false false true false true = true := by decide
example : branch_park_27 false false false true false true = false := by decide
example : branch_park_27 true true false false false true = true := by decide
example : branch_park_27 true false false false false true = false := by decide
example : branch_park_27 true false true false false true = true := by decide
example : branch_park_27 true false false true true false = true := by decide
example : branch_park_27 true false false true false false = false := by decide

/- 原文 · 浙江政报原文，原第二十九条
第二十八条（关键词节选）　……施行……
-/
-- 原第二十九条前移。只判断条例最初起算日，不判断修正决定的效力。
def check_park_28 := reached 20070101
theorem rule_park_28 (d : Nat) (h : check_park_28 d) (later : Nat) (le : d ≤ later) :
    check_park_28 later := reached_later h le
example : ¬ check_park_28 20061231 ∧ check_park_28 20070101 := by
  unfold check_park_28 reached
  decide

end LocalLaw.«浙江省».«温州生态园»
