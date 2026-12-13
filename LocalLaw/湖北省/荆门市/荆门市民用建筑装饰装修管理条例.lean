import Std

/- 《荆门市民用建筑装饰装修管理条例》
荆门市人民代表大会常务委员会 · 索引公布日 2023-10-27，施行日 2023-10-27
https://flk.npc.gov.cn/detail?id=ff8081818bd2739d018bfebe28172326
-/

namespace LocalLaw.«湖北省».«荆门市».«荆门市民用建筑装饰装修管理条例»

/- 原文
第二条　在本市实行城市化管理区域内从事民用建筑装饰装修活动，实施对民用建筑装饰装修活动的监督管理，应当遵守本条例。
抢险救灾及其他临时性房屋建筑和村庄规划范围内自建二层以下住宅的装饰装修活动，不适用本条例。
-/

/- 城市化管理区域内民用建筑装饰装修活动的适用范围。城市化管理区域内的民用建筑装饰装修活动原则上适用本条例，抢险救灾及其他临时性房屋建筑与村庄规划范围内自建二层以下住宅的装修活动除外。 -/
def renovationCovered
    (urbanManaged emergencyBuilding temporaryBuilding villagePlan selfBuilt residence atMostTwoFloors : Bool) : Prop :=
  urbanManaged = true ∧ emergencyBuilding = false ∧ temporaryBuilding = false ∧
    ¬ (villagePlan = true ∧ selfBuilt = true ∧ residence = true ∧ atMostTwoFloors = true)

theorem villageSelfBuiltHousingExcluded (u e t : Bool) :
    ¬ renovationCovered u e t true true true true := by
  intro h
  exact h.2.2.2 ⟨rfl, rfl, rfl, rfl⟩

example : renovationCovered true false false true true true false := by unfold renovationCovered; decide
example : ¬ renovationCovered true false false true true true true := by unfold renovationCovered; decide

/- 原文
第十一条　未经原设计单位或者具有相应资质等级的设计单位提出设计方案，不得有下列变动建筑主体和承重结构的行为：
（一）拆除承重梁、柱、板、墙；
（二）在承重墙上开凿壁柜、开凿门窗；
（三）在楼板开凿或者扩大洞口；
（四）在承重梁、柱上开槽或者打孔；
（五）其他变动建筑主体和承重结构的行为。
-/

/- 变动建筑主体和承重结构的设计方案条件。列明的主体和承重结构变动须由原设计单位或具有相应资质等级的设计单位提出设计方案。 -/
def structuralAlterationBarred (coveredAlteration originalDesign qualifiedDesign : Bool) : Prop :=
  coveredAlteration = true ∧ originalDesign = false ∧ qualifiedDesign = false

theorem qualifiedDesignSatisfiesCondition (c o : Bool) :
    ¬ structuralAlterationBarred c o true := by
  intro h
  cases h.2.2

example : structuralAlterationBarred true false false := by unfold structuralAlterationBarred; decide
example : ¬ structuralAlterationBarred true true false := by unfold structuralAlterationBarred; decide

/- 原文
第十七条　办理住宅装饰装修登记的单位应当书面告知装饰装修人有关住宅装饰装修的禁止事项、施工时间、垃圾处置等规定。
-/

/- 住宅装饰装修登记单位书面告知。登记单位应当书面告知禁止事项、施工时间和垃圾处置等规定。 -/
def renovationNoticeComplete (written prohibitions hours waste : Bool) : Prop :=
  written = true ∧ prohibitions = true ∧ hours = true ∧ waste = true

theorem oralNoticeInsufficient (p h w : Bool) :
    ¬ renovationNoticeComplete false p h w := by
  intro notice
  cases notice.1

example : renovationNoticeComplete true true true true := by unfold renovationNoticeComplete; decide
example : ¬ renovationNoticeComplete true true false true := by unfold renovationNoticeComplete; decide

end LocalLaw.«湖北省».«荆门市».«荆门市民用建筑装饰装修管理条例»


/- 《荆门市民用建筑装饰装修管理条例》
荆门市人民代表大会常务委员会 · 索引公布日 2023-10-27，施行日 2023-10-27
https://flk.npc.gov.cn/detail?id=ff8081818bd2739d018bfebe28172326
-/

namespace LocalLaw.«湖北省».«荆门市».«荆门市民用建筑装饰装修管理条例».Extra25

/- 原文
第二十五条　依法可以不办理施工许可的公共建筑装饰装修工程，除适用本条例第二十三条的规定之外，同时适用本条例有关住宅装饰装修的管理规定。
-/

/- 不需施工许可的公共建筑装饰装修工程。公共建筑装饰装修工程依法可以不办理施工许可的，适用第二十三条以及本条例有关住宅装饰装修的管理规定。 -/
def additionalRulesUnderArticle25 (publicBuildingRenovation permitExempt : Bool) :
    List String :=
  if publicBuildingRenovation && permitExempt then ["第二十三条", "有关住宅装饰装修的管理规定"]
  else []

theorem permitExemptPublicRenovationFollowsBothRules :
    additionalRulesUnderArticle25 true true = ["第二十三条", "有关住宅装饰装修的管理规定"] := by rfl

example : additionalRulesUnderArticle25 true true =
    ["第二十三条", "有关住宅装饰装修的管理规定"] := by rfl
example : additionalRulesUnderArticle25 true false = [] := by rfl
example : additionalRulesUnderArticle25 false true = [] := by rfl

end LocalLaw.«湖北省».«荆门市».«荆门市民用建筑装饰装修管理条例».Extra25
