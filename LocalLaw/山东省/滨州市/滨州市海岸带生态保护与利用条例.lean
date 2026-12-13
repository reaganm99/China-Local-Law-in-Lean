import Std

/- 《滨州市海岸带生态保护与利用条例》
滨州市人民代表大会常务委员会 · 索引公布日 2026-07-27，施行日 2026-08-15
https://flk.npc.gov.cn/detail?id=ff8081819ff541ea01a0245c74486b2c
-/

namespace LocalLaw.«山东省».«滨州市».«滨州市海岸带生态保护与利用条例»

/- 原文
第十九条　市、县（区）人民政府应当制定海岸带生态修复计划，组织对因海水入侵、海岸侵蚀、海洋自然灾害、外来物种入侵、人类活动等造成的生态破坏或者功能退化区域进行综合治理和生态修复；开展海岸生态廊道建设和海漂垃圾清理，最大限度保留或者恢复原有自然风貌。
-/

/- 生态保护。市、县（区）人民政府应组织对所列因素造成生态破坏或功能退化的区域进行综合治理和生态修复。 -/
def coastalRestorationRequired (coveredCause ecologicalDamage functionalDecline : Bool) : Bool :=
  coveredCause && (ecologicalDamage || functionalDecline)

theorem functionalDeclineTriggersRestoration (ecologicalDamage : Bool) :
    coastalRestorationRequired true ecologicalDamage true = true := by
  simp [coastalRestorationRequired]

example : coastalRestorationRequired true false true = true := by decide
example : coastalRestorationRequired true false false = false := by decide

/- 原文
第二十条　任何单位和个人不得非法圈占滩涂，不得非法开采海砂、贝壳砂资源，不得在严格保护区域、限制开发区域及沿海防护林地内从事砍柴、放牧、采土、采药、挖塘、打井、修坟、烧荒、野炊等活动。
-/

/- 生态保护。非法圈占滩涂和非法开采海砂或贝壳砂均被禁止；在规定区域内也禁止从事所列活动。 -/
def coastalConductProhibited
    (unlawfulTidalFlatEnclosure unlawfulSandExtraction coveredArea listedActivity : Bool) : Bool :=
  unlawfulTidalFlatEnclosure || unlawfulSandExtraction || (coveredArea && listedActivity)

theorem listedActivityProhibitedInCoveredArea
    (unlawfulTidalFlatEnclosure unlawfulSandExtraction : Bool) :
    coastalConductProhibited unlawfulTidalFlatEnclosure unlawfulSandExtraction true true = true := by
  simp [coastalConductProhibited]

example : coastalConductProhibited false true false false = true := by decide
example : coastalConductProhibited false false false true = false := by decide

end LocalLaw.«山东省».«滨州市».«滨州市海岸带生态保护与利用条例»


/- 《滨州市海岸带生态保护与利用条例》
滨州市人民代表大会常务委员会 · 索引公布日 2026-07-27，施行日 2026-08-15
https://flk.npc.gov.cn/detail?id=ff8081819ff541ea01a0245c74486b2c
-/

namespace LocalLaw.«山东省».«滨州市».«滨州市海岸带生态保护与利用条例».Extra14

/- 原文
第十四条　在海岸带范围内，除严格保护区域和限制开发区域外，划为优化利用区域。
-/

/- 海岸带区域分类。海岸带范围内，既非严格保护区域也非限制开发区域的区域划为优化利用区域。 -/
def designatedForOptimizedUse (withinCoastalBelt strictProtection restrictedDevelopment : Bool) :
    Bool :=
  withinCoastalBelt && !strictProtection && !restrictedDevelopment

theorem exceptionExcludesOptimizedUse (strict restricted : Bool)
    (h : (strict || restricted) = true) :
    designatedForOptimizedUse true strict restricted = false := by
  cases strict <;> cases restricted <;> simp_all [designatedForOptimizedUse]

example : designatedForOptimizedUse true false false = true := rfl
example : designatedForOptimizedUse true false true = false := rfl
example : designatedForOptimizedUse false false false = false := rfl

end LocalLaw.«山东省».«滨州市».«滨州市海岸带生态保护与利用条例».Extra14
