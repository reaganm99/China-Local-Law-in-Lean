import Std

/- 《抚顺市水土保持条例》
抚顺市人民代表大会常务委员会 · 索引公布日 2016-11-11，施行日 2017-01-01
https://flk.npc.gov.cn/detail?id=4028abcc612777930161281dc2105f0d
-/

namespace LocalLaw.«辽宁省».«抚顺市».«抚顺市水土保持条例»

/- 原文
第七条　有关基础设施建设、矿产资源开发、城镇建设、公共服务设施建设、土地开发整理等方面的规划，在实施过程中可能造成水土流失的，规划的组织编制机关应当在规划中设置水土保持篇章，提出水土流失预防和治理的专项对策和措施，并在规划报请审批前征求本级人民政府水行政主管部门意见。
未提出水土流失预防和治理的专项对策和措施，或者提出的专项对策和措施不符合要求的，规划审批机关应当要求其补充或者修改；不补充或者修改的，规划审批机关不予批准。
-/

/- 第七条第二款规划审批。对第一款所指可能造成水土流失的规划，未提出专项对策和措施，或者提出的内容不符合要求时，应当要求补充或者修改。不补充或者修改的，审批机关不予批准。 -/
inductive PlanMeasures where
  | missing | inadequate | adequate
  deriving DecidableEq

def requiresPlanCorrection (measures : PlanMeasures) : Bool :=
  decide (measures ≠ .adequate)

def planApprovalBarred (measures : PlanMeasures) (supplementedOrRevised : Bool) : Bool :=
  requiresPlanCorrection measures && !supplementedOrRevised

theorem missingMeasuresWithoutCorrectionBarApproval :
    planApprovalBarred .missing false = true := by decide

example : planApprovalBarred .inadequate false = true := by decide
example : planApprovalBarred .adequate false = false := by decide
example : planApprovalBarred .missing true = false := by decide

/- 原文
第十三条　对应当编制水土保持方案的生产建设项目，未编制水土保持方案或者水土保持方案未经水行政主管部门批准的，发展改革、国土资源、住建、交通等相关立项审批部门不予立项审批，生产建设项目不得开工建设。
-/

/- 第十三条项目立项及开工。应当编制水土保持方案的生产建设项目，缺少方案或者方案未经水行政主管部门批准时，不予立项审批并且不得开工。 -/
def projectRestrictions (planRequired hasPlan waterAuthorityApproved : Bool) : Bool × Bool :=
  let barred := planRequired && !(hasPlan && waterAuthorityApproved)
  (barred, barred)

theorem missingRequiredPlanBarsApprovalAndWork (waterAuthorityApproved : Bool) :
    projectRestrictions true false waterAuthorityApproved = (true, true) := by
  simp [projectRestrictions]

example : projectRestrictions true true false = (true, true) := by decide
example : projectRestrictions true true true = (false, false) := by decide
example : projectRestrictions false false false = (false, false) := by decide

/- 原文
第十四条　水土保持方案经批准后，生产建设项目有下列重大变化的，生产建设单位应当依法补充或者修改水土保持方案，并报原审批机关批准：
（一）改变生产建设项目地点的；
（二）生产建设项目占地面积或者挖填土石方总量超过原批准方案的百分之三十的；
（三）公路、铁路以及供电、供气、供油、供排水等线型项目，线路横向变更二百米以上并且变更超过原批准方案的百分之三十的；
（四）其他依法需要补充或者修改水土保持方案的。
-/

/- 第十四条批准后重大变化。已批准的生产建设项目方案出现地点改变，或者占地或土石方增幅严格超过百分之三十，或者线型项目横向变更达到二百米且变更比例严格超过百分之三十，或者有其他法定事由时，应补充或者修改并报原机关批准。幅度按同单位整数表示，原批准基数须为正。 -/
def increaseOverThirtyPercent (increase original : Nat) : Bool :=
  decide (0 < original ∧ 30 * original < 100 * increase)

def mustReviseAndResubmit (approved siteChanged linearProject otherLegalGround : Bool)
    (landIncrease originalLand earthIncrease originalEarth lateralMeters
      changedExtent originalExtent : Nat) : Bool :=
  approved && (siteChanged || increaseOverThirtyPercent landIncrease originalLand ||
    increaseOverThirtyPercent earthIncrease originalEarth ||
    (linearProject && decide (200 ≤ lateralMeters) &&
      increaseOverThirtyPercent changedExtent originalExtent) || otherLegalGround)

theorem exactlyTwoHundredMetersCanTriggerRevision (changed original : Nat)
    (positive : 0 < original) (over : 30 * original < 100 * changed) :
    mustReviseAndResubmit true false true false 0 100 0 100 200 changed original = true := by
  simp [mustReviseAndResubmit, increaseOverThirtyPercent, positive, over]

example : mustReviseAndResubmit true false true false 30 100 0 100 200 30 100 = false := by decide
example : mustReviseAndResubmit true false true false 0 100 0 100 199 31 100 = false := by decide
example : mustReviseAndResubmit true false false false 31 100 0 100 0 0 100 = true := by decide
example : mustReviseAndResubmit false true true false 31 100 0 100 200 31 100 = false := by decide

/- 原文
第二十二条　开办生产建设项目或者从事其他生产建设活动，损坏水土保持设施、地貌植被，不能恢复原有水土保持功能的，应当按量、按价缴纳水土保持补偿费。
水土保持补偿费专项用于水土流失预防和治理，任何单位和个人不得截留、挤占和挪用。
-/

/- 第二十二条第一款补偿费触发。开办生产建设项目或者从事其他生产建设活动，造成条文所列设施、地貌植被损坏且无法恢复原有水土保持功能的，应按量、按价缴纳补偿费。 -/
def compensationRequired (productionOrConstruction statutoryDamage canRestoreFunction : Bool) :
    Bool :=
  productionOrConstruction && statutoryDamage && !canRestoreFunction

theorem restorableFunctionDoesNotTriggerFee (activity damage : Bool) :
    compensationRequired activity damage true = false := by
  simp [compensationRequired]

example : compensationRequired true true false = true := by decide
example : compensationRequired true false false = false := by decide
example : compensationRequired true true true = false := by decide

/- 原文
第二十三条　违反本条例第八条第一款规定的，由县级以上水行政主管部门责令停止违法行为，限期采取补救措施，没收违法所得，并按照下列标准处罚：
（一）对个人取土、挖砂、采石二十立方米以下的处一千元罚款；超过二十立方米的处每立方米五十元罚款，罚款最高额度不得超过一万元；
（二）对单位取土、挖砂、采石二百立方米以下的处二万元罚款；超过二百立方米的处每立方米一百元罚款，罚款最高额度不得超过二十万元。
-/

/- 第二十三条罚款数额。以违反第八条第一款为适用前提，在开采量以整立方米计时按个人、单位分别使用对应的定额及按量封顶档。 -/
inductive Excavator where
  | individual | organization

def excavationFine (actor : Excavator) (cubicMeters : Nat) : Nat :=
  match actor with
  | .individual => if cubicMeters ≤ 20 then 1000 else min 10000 (50 * cubicMeters)
  | .organization => if cubicMeters ≤ 200 then 20000 else min 200000 (100 * cubicMeters)

theorem individualFineCapsAboveTwoHundred (volume : Nat) (h : 200 < volume) :
    excavationFine .individual volume = 10000 := by
  have beyondFixed : ¬ volume ≤ 20 := by omega
  have reachesCap : 10000 ≤ 50 * volume := by omega
  simp [excavationFine, beyondFixed, Nat.min_eq_left reachesCap]

example : excavationFine .individual 20 = 1000 := by decide
example : excavationFine .individual 21 = 1050 := by decide
example : excavationFine .organization 200 = 20000 := by decide
example : excavationFine .organization 2001 = 200000 := by decide

end LocalLaw.«辽宁省».«抚顺市».«抚顺市水土保持条例»


/- 《抚顺市水土保持条例》
抚顺市人民代表大会常务委员会 · 索引公布日 2016-11-11，施行日 2017-01-01
https://flk.npc.gov.cn/detail?id=4028abcc612777930161281dc2105f0d
-/

namespace LocalLaw.«辽宁省».«抚顺市».«抚顺市水土保持条例».Extra18

/- 原文
第十八条　建设公园、广场、人行道、露天停车场等市政设施，除必须的硬化措施外，应当种植林草，使用透水、蓄水新技术、新材料代替硬覆盖，通过雨水入渗增加土壤含水量，预防裸露地面的水土流失，改善生态环境。
-/

/- 全文。公园广场、人行道等非必要硬化部分采用种植及透水蓄水材料，预防水土流失。 -/
def municipalSurfaceProtection18 (listedMunicipalWork necessaryHardening plantCover permeableOrStorageMaterials : Bool) : Bool := listedMunicipalWork && !necessaryHardening && plantCover && permeableOrStorageMaterials
theorem municipalSurfaceProtection18Positive : municipalSurfaceProtection18 true false true true = true := rfl
example : municipalSurfaceProtection18 true false true true = true := rfl
example : municipalSurfaceProtection18 true true true true = false := rfl

end LocalLaw.«辽宁省».«抚顺市».«抚顺市水土保持条例».Extra18
