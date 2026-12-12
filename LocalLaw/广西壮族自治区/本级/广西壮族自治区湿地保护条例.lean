import Std

/- 《广西壮族自治区湿地保护条例》
广西壮族自治区人民代表大会常务委员会 · 索引公布日 2014-11-28
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127e75d022689
-/

namespace LocalLaw.«广西壮族自治区».«本级».«广西壮族自治区湿地保护条例»

/- 原文
第十七条　经批准的湿地保护规划不得擅自修改、调整。确需修改、调整的，应当按照规划编制程序进行，并报原审批机关批准。
-/

/- 已批准湿地保护规划的修改和调整。确需调整的变更应遵循规划编制程序，并报原审批机关批准。 -/
def revisionConditions (necessary followsDrafting originalApproval : Bool) : Bool :=
  necessary && followsDrafting && originalApproval

theorem revision_requires_original_approval (necessary followsDrafting : Bool) :
    revisionConditions necessary followsDrafting false = false := by
  simp [revisionConditions]

example : revisionConditions true true true = true := by decide
example : revisionConditions true false true = false := by decide

/- 原文
第二十三条　对具有特殊保护价值、又不具备建立湿地自然保护区或者湿地公园条件，但具备下列条件之一的湿地，可以建立湿地保护小区：
(一)湿地生态区位比较重要；
(二)湿地生态系统具有典型性；
(三)受保护的野生生物物种分布相对集中。
-/

/- 湿地保护小区的设立条件。湿地须具有特殊保护价值，同时不具备建立保护区和湿地公园的条件，并至少符合所列三项生态条件之一。 -/
def smallProtectionArea (specialValue reserveEligible parkEligible
    importantLocation typicalEcosystem concentratedSpecies : Bool) : Bool :=
  specialValue && !reserveEligible && !parkEligible &&
    (importantLocation || typicalEcosystem || concentratedSpecies)

theorem park_eligibility_excludes_small_protection_area
    (specialValue reserveEligible importantLocation typicalEcosystem concentratedSpecies : Bool) :
    smallProtectionArea specialValue reserveEligible true
      importantLocation typicalEcosystem concentratedSpecies = false := by
  simp [smallProtectionArea]

example : smallProtectionArea true false false false true false = true := by decide
example : smallProtectionArea true false false false false false = false := by decide

end LocalLaw.«广西壮族自治区».«本级».«广西壮族自治区湿地保护条例»
