import Std

/- 《温州市市容和环境卫生管理条例》
温州市人民代表大会常务委员会 · 索引公布日 2026-08-06，施行日 2026-08-15
https://flk.npc.gov.cn/detail?id=ff8081819ff541ea01a06a80a33c3da3
-/

namespace LocalLaw.«浙江省».«温州市».«温州市市容和环境卫生管理条例»

/- 原文
第二十四条　市、县（市）规划主管部门应当会同市场监管、市容环境卫生、公安等部门，根据城市总体规划、城市容貌标准的要求和本条例的规定，编制户外广告设施设置专项规划，经本级人民政府批准后公布实施。
市、县（市）市容环境卫生主管部门应当会同规划、市场监管、公安等部门，根据户外广告设施设置专项规划和城市容貌标准等规定，编制户外广告设施设置技术规范，经本级人民政府批准后公布实施。
-/

/- 户外广告设施设置专项规划的编制和公布实施。市、县（市）规划主管部门会同有关部门，依据城市总体规划、城市容貌标准和本条例编制专项规划，经本级人民政府批准后公布实施 -/
def planPublicationPrerequisites
    (jointlyPrepared basedOnOverallPlan basedOnAppearanceStandards basedOnOrdinance : Bool)
    (preparationCompletedAt sameLevelApprovalAt publishedAt implementedAt : Nat) : Prop :=
  jointlyPrepared = true ∧ basedOnOverallPlan = true ∧
    basedOnAppearanceStandards = true ∧ basedOnOrdinance = true ∧
    preparationCompletedAt < sameLevelApprovalAt ∧
    sameLevelApprovalAt < publishedAt ∧ publishedAt ≤ implementedAt

theorem planPublicationRequiresJointPreparationAndAllBases
    (jointlyPrepared overallPlan appearanceStandards ordinance : Bool)
    (prepared approved published implemented : Nat)
    (requirements : planPublicationPrerequisites
      jointlyPrepared overallPlan appearanceStandards ordinance prepared approved published implemented) :
    jointlyPrepared = true ∧ overallPlan = true ∧
      appearanceStandards = true ∧ ordinance = true :=
  ⟨requirements.1, requirements.2.1, requirements.2.2.1, requirements.2.2.2.1⟩

example : planPublicationPrerequisites true true true true 0 1 2 2 := by
  unfold planPublicationPrerequisites
  decide

example : ¬ planPublicationPrerequisites true true true false 0 1 2 3 := by
  unfold planPublicationPrerequisites
  decide

example : ¬ planPublicationPrerequisites true true true true 0 2 1 3 := by
  unfold planPublicationPrerequisites
  decide

/- 原文
第二十六条　利用城市道路、桥梁、公路、铁路、机场、车站、码头、公交站点、广场、绿地以及其他公共场所、公共设施和各类国有产权性质的建（构）筑物设置户外商业广告，应当通过招标、拍卖等方式有偿取得利用公共场所、公共设施等设置广告的使用权。使用权期限届满后，设置人应当拆除设施，恢复原状。
-/

/- 公共场所等户外商业广告使用权期限届满。利用条文所列场所、设施或国有产权建构筑物设置户外商业广告，使用权届满时设置人应拆除设施并恢复原状 -/
def adRemovalAndRestorationRequired
    (usesCoveredProperty commercialOutdoorAd rightExpired : Bool) : Bool :=
  usesCoveredProperty && commercialOutdoorAd && rightExpired

theorem expiredCommercialAdTriggersRestoration :
    adRemovalAndRestorationRequired true true true = true := rfl

example : adRemovalAndRestorationRequired true true true = true := rfl
example : adRemovalAndRestorationRequired true true false = false := rfl
example : adRemovalAndRestorationRequired true false true = false := rfl

end LocalLaw.«浙江省».«温州市».«温州市市容和环境卫生管理条例»
