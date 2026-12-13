import Std

/- 《北海市涠洲岛生态环境保护条例》
北海市人民代表大会常务委员会 · 索引公布日 2018-06-20，施行日 2018-07-01
https://flk.npc.gov.cn/detail?id=2c90e5bb65c68cfd0166533bd9fd0356
-/

namespace LocalLaw.«广西壮族自治区».«北海市».«北海市涠洲岛生态环境保护条例»

/- 原文
第二条　本条例适用于涠洲岛、斜阳岛岛屿及其海岸线向外6公里的海域范围,该范围以下简称涠洲岛生态环境保护范围。
在前款规定范围内从事生态环境保护以及相关开发利用和管理活动的单位和个人，应当遵守本条例。
-/

/- 两岛及周边海域的地理范围与活动范围。两岛陆地及海岸线向外六公里内海域，从事保护或相关开发利用和管理活动须遵守 -/
def islandProtectionArea (onEitherIsland relevantSea : Bool) (metres : Nat) : Bool :=
  onEitherIsland || (relevantSea && decide (metres ≤ 6000))

def islandRegulationApplies (inArea protection relatedUse relatedManagement : Bool) : Bool :=
  inArea && (protection || relatedUse || relatedManagement)

theorem sixKilometreBoundaryIncluded : islandProtectionArea false true 6000 = true := rfl

example : islandRegulationApplies (islandProtectionArea false true 6000) false true false = true := rfl
example : islandRegulationApplies (islandProtectionArea false true 6001) true false false = false := rfl

/- 原文
第二十二条　涠洲岛生态环境保护范围为野生鸟类禁猎区，禁止以任何方式猎捕、杀害和销售野生鸟类。
-/

/- 生态环境保护范围内野生鸟类禁猎与禁售。保护范围内捕猎、杀害、销售野生鸟类任一受禁 -/
def wildBirdActivityProhibited (inArea hunting killing selling : Bool) : Bool :=
  inArea && (hunting || killing || selling)

theorem wildBirdSaleProhibitedWithoutHunting :
    wildBirdActivityProhibited true false false true = true := rfl

example : wildBirdActivityProhibited true true false false = true := rfl
example : wildBirdActivityProhibited false false false true = false := rfl

/- 原文
第二十三条　禁止制造、销售、使用国家和自治区禁用的渔具。
禁止炸鱼、毒鱼、电鱼和使用高压水枪、电子射枪、拖网等破坏渔业资源的工具进行捕捞。
-/

/- 禁用渔具的制造、销售、使用。限于首款，国家或自治区禁用的渔具不得制造、销售或使用 -/
def bannedGearActivity (nationalBan regionalBan manufacture sell use : Bool) : Bool :=
  (nationalBan || regionalBan) && (manufacture || sell || use)

theorem regionalGearBanBarsSale : bannedGearActivity false true false true false = true := rfl

example : bannedGearActivity true false true false false = true := rfl
example : bannedGearActivity false false false false true = false := rfl

end LocalLaw.«广西壮族自治区».«北海市».«北海市涠洲岛生态环境保护条例»


/- 《北海市涠洲岛生态环境保护条例》
北海市人民代表大会常务委员会 · 索引公布日 2018-06-20，施行日 2018-07-01
https://flk.npc.gov.cn/detail?id=2c90e5bb65c68cfd0166533bd9fd0356
-/

namespace LocalLaw.«广西壮族自治区».«北海市».«北海市涠洲岛生态环境保护条例».Extra31

/- 原文
第三十一条　涠洲岛旅游发展应当以生态环境承载力为前提，旅游项目、景点和线路的规划、建设应当符合生态环境保护的要求，上岛游客实行总量控制。
-/

/- 涠洲岛旅游发展及上岛游客管控。旅游发展以生态环境承载力为前提，旅游项目、景点和线路的规划和建设须符合生态环境保护要求，上岛游客实行总量控制。 -/
def meetsTourismRequirements
    (respectsCapacity planningComplies constructionComplies controlsVisitorTotal : Bool) : Bool :=
  respectsCapacity && planningComplies && constructionComplies && controlsVisitorTotal

theorem visitorCapRequired (planningComplies constructionComplies : Bool) :
    meetsTourismRequirements true planningComplies constructionComplies false = false := by
  cases planningComplies <;> cases constructionComplies <;> decide

example : meetsTourismRequirements true true true true = true := by decide
example : meetsTourismRequirements false true true true = false := by decide

/- 原文
第三十三条　严格控制在沙滩、海上经营游乐项目的类型及数量。经依法批准经营的旅游项目实行安全责任业主负责制。
-/

/- 沙滩、海上游乐项目管控与旅游项目业主责任。在沙滩或者海上经营的游乐项目须严格控制类型及数量，经依法批准经营的旅游项目由该项目业主承担安全责任。 -/
def strictTypesAndCountsControl (recreation onBeach offshore : Bool) : Bool :=
  recreation && (onBeach || offshore)

def ownerResponsibleForSafety (tourismProject lawfullyApproved : Bool) : Bool :=
  tourismProject && lawfullyApproved

theorem offshoreRecreationControlAndApprovedOwnerResponsibility (onBeach : Bool) :
    strictTypesAndCountsControl true onBeach true = true ∧
    ownerResponsibleForSafety true true = true := by
  cases onBeach <;> decide

example : strictTypesAndCountsControl true true false = true := by decide
example : strictTypesAndCountsControl true false false = false := by decide
example : ownerResponsibleForSafety true false = false := by decide

end LocalLaw.«广西壮族自治区».«北海市».«北海市涠洲岛生态环境保护条例».Extra31
