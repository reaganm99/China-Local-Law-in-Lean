import Std

/- 《白城市城四家子城址保护条例》
白城市人民代表大会常务委员会 · 索引公布日 2021-12-02，施行日 2022-03-01
https://flk.npc.gov.cn/detail?id=ff8081817e9b236f017e9e8967d207c9
-/

namespace LocalLaw.«吉林省».«白城市».«白城市城四家子城址保护条例»

/- 原文
第十五条　在城址的保护范围内，不得从事下列活动：
（一）存放或者排放危害文物安全的易燃易爆或腐蚀性物品；
（二）建造坟墓以及焚烧丧葬、祭祀用品；
（三）擅自从事取土、挖沙、采石或修筑沟渠等活动；
（四）攀爬城墙，在城墙上驾驶交通工具，在城墙上堆放柴草、杂物或者垃圾等废弃物；
（五）垦荒、规模化养殖、开垦水田、深耕等；
（六）擅自从事挖窑、打井等挖掘或钻探作业；
（七）法律、法规禁止的其他行为。
-/

/- 第十五条第四项。在城址保护范围内禁止攀爬城墙、在城墙上驾驶交通工具或堆放废弃物。 -/
def wallConductProhibited (inProtectedArea climbsWall drivesOnWall pilesWasteOnWall : Bool) : Bool :=
  inProtectedArea && (climbsWall || drivesOnWall || pilesWasteOnWall)

theorem wallConductWithinProtectedArea (climbsWall drivesOnWall pilesWasteOnWall : Bool) :
    wallConductProhibited true climbsWall drivesOnWall pilesWasteOnWall = true ↔
      climbsWall = true ∨ drivesOnWall = true ∨ pilesWasteOnWall = true := by
  cases climbsWall <;> cases drivesOnWall <;> cases pilesWasteOnWall <;>
    simp [wallConductProhibited]

example : wallConductProhibited true false true false = true := by decide
example : wallConductProhibited false true false true = false := by decide

/- 原文
第十七条　对危害城址本体安全或者破坏城址历史风貌的现有建筑物、构筑物，应当依法及时调查处理，必要时，对该建筑物、构筑物予以拆迁。
-/

/- 第十七条既有建筑物和构筑物。既有建筑物或构筑物危害城址本体安全或破坏历史风貌的，应当依法及时调查处理。必要时予以拆迁。 -/
def siteStructureHandling (existingStructure endangersSite harmsHistoricAppearance necessary : Bool) :
    Bool × Bool :=
  let investigate := existingStructure && (endangersSite || harmsHistoricAppearance)
  (investigate, investigate && necessary)

theorem historicAppearanceDamageRequiresHandling (endangersSite necessary : Bool) :
    siteStructureHandling true endangersSite true necessary = (true, necessary) := by
  simp [siteStructureHandling]

example : siteStructureHandling true true false true = (true, true) := by decide
example : siteStructureHandling true false false true = (false, false) := by decide
example : siteStructureHandling true false true false = (true, false) := by decide

end LocalLaw.«吉林省».«白城市».«白城市城四家子城址保护条例»
