import Std

/- 《内蒙古自治区大青山国家级自然保护区条例》
内蒙古自治区人民代表大会常务委员会 · 索引公布日 2026-05-21，施行日 2026-05-21
https://flk.npc.gov.cn/detail?id=ff8081819e48b493019ed8c4c7c82207
-/

namespace LocalLaw.«内蒙古自治区».«本级».«内蒙古自治区大青山国家级自然保护区条例»

/- 原文
第十四条　保护区划分为核心保护区和一般控制区，实行分区管控。
保护区的下列区域应当划为核心保护区：
（一）自然生态系统保存完整或者生态脆弱需要休养生息的区域；
（二）珍稀濒危野生动植物物种的关键分布区域以及生态廊道重要节点；
（三）重要自然遗迹的集中分布区域；
（四）其他需要重点保护的区域。
核心保护区以外的区域划为一般控制区。
-/

/- 保护区分区条件。任一条文所列情形成立即划为核心保护区，其余划为一般控制区。 -/
def coreZone (intact fragileNeedsRecovery keyDistribution importantCorridorNode
    concentratedRelics otherwiseNeedsProtection : Bool) : Bool :=
  intact || fragileNeedsRecovery || keyDistribution || importantCorridorNode ||
    concentratedRelics || otherwiseNeedsProtection

def generalZone (intact fragileNeedsRecovery keyDistribution importantCorridorNode
    concentratedRelics otherwiseNeedsProtection : Bool) : Bool :=
  !(coreZone intact fragileNeedsRecovery keyDistribution importantCorridorNode
    concentratedRelics otherwiseNeedsProtection)

theorem generalZone_iff (a b c d e f : Bool) :
    generalZone a b c d e f = true ↔
      a = false ∧ b = false ∧ c = false ∧ d = false ∧ e = false ∧ f = false := by
  simp [generalZone, coreZone, and_assoc]

example : generalZone false false false false false false = true := by decide
example : generalZone false false false true false false = false := by decide

/- 原文
第十五条　保护区区域内原有居民的生产生活活动，应当以不超出现有规模和利用强度、合理改善生产生活条件为前提。
根据保护和管理需要，保护区区域内原有居民确有必要迁出的，由有关人民政府妥善安置。
-/

/- 原有居民生产生活活动前提。原有居民的活动不超出现有规模和利用强度，并合理改善生产生活条件。 -/
def residentActivity (scaleWithin intensityWithin reasonableImprovement : Bool) : Bool :=
  scaleWithin && intensityWithin && reasonableImprovement

theorem residentActivity_iff (scaleWithin intensityWithin reasonableImprovement : Bool) :
    residentActivity scaleWithin intensityWithin reasonableImprovement = true ↔
      scaleWithin = true ∧ intensityWithin = true ∧ reasonableImprovement = true := by
  simp [residentActivity, and_assoc]

example : residentActivity true true true = true := by decide
example : residentActivity true false true = false := by decide
example : residentActivity true true false = false := by decide

end LocalLaw.«内蒙古自治区».«本级».«内蒙古自治区大青山国家级自然保护区条例»
