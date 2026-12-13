import Std

/- 《三明市城市市容和环境卫生管理条例》
三明市人民代表大会常务委员会 · 索引公布日 2026-09-29，施行日 2026-09-29
https://flk.npc.gov.cn/detail?id=ff808181a1440cda01a18576fc1732fc
-/

namespace LocalLaw.«福建省».«三明市».«三明市城市市容和环境卫生管理条例»

/- 原文
第十八条　城市雕塑和各种街景小品应当内容健康，造型、风格、色彩与周边环境协调，出现污损、破旧的，管理者应当及时更新、修复或者拆除。
-/

/- 城市雕塑和街景小品污损、破旧时的处理。污损或破旧任一情形出现，管理者须及时更新、修复或拆除。 -/
def streetFeatureRemedy
    (damaged deteriorated promptlyUpdated promptlyRestored promptlyRemoved : Bool) : Prop :=
  (damaged = true ∨ deteriorated = true) →
    (promptlyUpdated = true ∨ promptlyRestored = true ∨ promptlyRemoved = true)

theorem deterioration_requires_update_without_other_remedy
    (damaged deteriorated updated restored removed : Bool)
    (hDeteriorated : deteriorated = true) (hNoRestoration : restored ≠ true)
    (hNoRemoval : removed ≠ true)
    (hCompliant : streetFeatureRemedy damaged deteriorated updated restored removed) :
    updated = true := by
  rcases hCompliant (Or.inr hDeteriorated) with hUpdated | hRestored | hRemoved
  · exact hUpdated
  · exact (hNoRestoration hRestored).elim
  · exact (hNoRemoval hRemoved).elim

example : streetFeatureRemedy true false false true false := by
  unfold streetFeatureRemedy
  decide

example : ¬ streetFeatureRemedy false true false false false := by
  unfold streetFeatureRemedy
  decide

/- 原文
第二十五条　市、县（市）市容和环境卫生行政主管部门应当会同规划、工商、公安等部门，根据户外广告专项规划和城市容貌标准等，制定户外广告、牌匾、标识设置的管理规定，并向社会公布。
-/

/- 户外广告、牌匾和标识设置管理规定的制定与公布。主管部门应会同有关部门，依据户外广告专项规划和城市容貌标准等制定管理规定，并向社会公布。 -/
def advertisingRuleProcedure (jointPreparation basedOnApplicablePlansAndStandards published : Bool) : Prop :=
  jointPreparation = true ∧ basedOnApplicablePlansAndStandards = true ∧ published = true

theorem advertising_rules_require_publication (jointPreparation basedOnPlansAndStandards : Bool)
    (h : advertisingRuleProcedure jointPreparation basedOnPlansAndStandards false) : False :=
  Bool.noConfusion h.2.2

example : advertisingRuleProcedure true true true := by
  unfold advertisingRuleProcedure
  decide

example : ¬ advertisingRuleProcedure true true false := by
  unfold advertisingRuleProcedure
  decide

end LocalLaw.«福建省».«三明市».«三明市城市市容和环境卫生管理条例»
