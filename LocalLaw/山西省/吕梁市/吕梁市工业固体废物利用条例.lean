import Std

/- 《吕梁市工业固体废物利用条例》
吕梁市人民代表大会常务委员会 · 索引公布日 2025-08-02，施行日 2025-09-01
https://flk.npc.gov.cn/detail?id=ff80818198a7ecd401994c3ed9ec259d
-/

namespace LocalLaw.«山西省».«吕梁市».«吕梁市工业固体废物利用条例»

/- 原文
第八条　市人民政府工业和信息化部门应当通过本级财政预算安排设立工业固体废物利用产业专项扶持资金，重点支持新兴的高附加值、高技术含量的工业固体废物利用产业发展。对工业固体废物产生单位、利用单位研发工业固体废物高质综合利用关键核心技术并实现产业化应用的，根据研发投入的一定比例给予奖励。
市、县（市、区）人民政府科技部门应当组织符合高新技术企业认定条件的工业固体废物利用单位，参加高新技术企业评定。对创建国家级、省级及市级重点实验室、技术创新中心、中试基地等的工业固体废物利用单位，科技部门应当一次性给予相应的建设经费支持。
市、县（市、区）人民政府发展和改革部门应当支持符合条件的大宗工业固体废物利用项目争取节能降碳专项资金。
市、县（市、区）税务部门应当对符合条件的工业固体废物利用单位落实所得税减免、环境保护税减免、增值税即征即退等优惠政策。
-/

/- 研发投入奖励。产生单位或利用单位研发高质综合利用关键核心技术并实现产业化应用，可进入按研发投入比例给予奖励的情形 -/
def researchReward (generator user coreTech industrialUse : Bool) : Bool :=
  (generator || user) && coreTech && industrialUse

theorem rewardRequiresIndustrialUse (g u c i : Bool)
    (h : researchReward g u c i = true) : i = true := by
  cases i <;> simp_all [researchReward]

example : researchReward false true true true = true := by decide
example : researchReward true false true false = false := by decide

/- 原文
第十八条　市、县（市、区）人民政府生态环境、公安、规划和自然资源、林业、应急管理、市场监督管理等部门，应当及时查处工业固体废物利用过程中的违法行为。
-/

/- 生态环境部门及时查处。以市县两级生态环境部门为例，对其职责范围内工业固体废物利用过程中的违法行为及时查处 -/
def timelyInvestigation (municipal county withinRemit inUtilization violation : Bool) : Bool :=
  (municipal || county) && withinRemit && inUtilization && violation

theorem investigationRequiresViolation (m c r u v : Bool)
    (h : timelyInvestigation m c r u v = true) : v = true ∧ u = true := by
  cases u <;> cases v <;> simp_all [timelyInvestigation]

example : timelyInvestigation false true true true true = true := by decide
example : timelyInvestigation true false true false true = false := by decide

end LocalLaw.«山西省».«吕梁市».«吕梁市工业固体废物利用条例»
