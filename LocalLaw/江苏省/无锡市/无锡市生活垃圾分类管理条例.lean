import Std

/- 《无锡市生活垃圾分类管理条例》
无锡市人民代表大会常务委员会 · 索引公布日 2026-08-14，施行日 2026-08-15
https://flk.npc.gov.cn/detail?id=ff8081819ff54ab801a080601d340ed1
-/

namespace LocalLaw.«江苏省».«无锡市».«无锡市生活垃圾分类管理条例»

/- 原文
第二十四条　生活垃圾应当分类收集，禁止将已经分类投放的生活垃圾混合收集。
可回收物和有害垃圾应当定期收集；厨余垃圾和其他垃圾应当每天定时定点收集。
-/

/- 生活垃圾分类收集。分别检验四类生活垃圾的收集安排，并禁止混合收集已经分类投放的垃圾。 -/
inductive CollectionCategory where
  | recyclable | hazardous | kitchen | other

def collectionScheduleMet (category : CollectionCategory)
    (regular daily fixedTime fixedPlace : Bool) : Bool :=
  match category with
  | .recyclable | .hazardous => regular
  | .kitchen | .other => daily && fixedTime && fixedPlace

def collectionMixingAllowed (sortedAtDisposal mixed : Bool) : Bool :=
  !(sortedAtDisposal && mixed)

theorem periodicRecyclingAndDailyKitchenWaste :
    collectionScheduleMet .recyclable true false false false = true ∧
    collectionScheduleMet .kitchen true false true true = false := by decide

example : collectionScheduleMet .other true true true true = true := by decide
example : collectionMixingAllowed true true = false := by decide

/- 原文
第二十七条　农村居民点生活垃圾纳入城市生活垃圾分类收集、运输系统。
人口分散的农村的生活垃圾无法纳入城市生活垃圾分类收集、运输系统的，在充分回收、合理利用基础上，可以因地制宜就近进行无害化处理。
-/

/- 分散农村生活垃圾。农村居民点原则上纳入城市分类收运系统。人口分散且无法纳入时，充分回收、合理利用后可以因地制宜就近进行无害化处理。 -/
def nearbyTreatmentAllowed
    (dispersed urbanCollectionAvailable recovered reused suitable nearby harmless : Bool) : Bool :=
  dispersed && !urbanCollectionAvailable && recovered && reused && suitable && nearby && harmless

theorem availableUrbanCollectionBlocksLocalException :
    nearbyTreatmentAllowed true true true true true true true = false := by decide

example : nearbyTreatmentAllowed true false true true true true true = true := by decide
example : nearbyTreatmentAllowed true false true false true true true = false := by decide

end LocalLaw.«江苏省».«无锡市».«无锡市生活垃圾分类管理条例»


/- 《无锡市生活垃圾分类管理条例》
无锡市人民代表大会常务委员会 · 索引公布日 2026-08-14，施行日 2026-08-15
https://flk.npc.gov.cn/detail?id=ff8081819ff54ab801a080601d340ed1
-/

namespace LocalLaw.«江苏省».«无锡市».«无锡市生活垃圾分类管理条例».Extra3

/- 原文
第三条　生活垃圾分类管理遵循政府推动、全民参与、城乡统筹、属地管理、因地制宜、简便易行的原则，按照循序渐进、分步实施的步骤推进，提高生活垃圾减量化、资源化、无害化处理水平。
-/

/- 垃圾分类管理原则、实施步骤和目标。分别登记政府推动等六项原则，循序渐进和分步实施两项步骤要求，以及减量化、资源化、无害化处理三项目标。 -/
inductive ClassificationPolicy where
  | governmentPromotion | universalParticipation | urbanRuralCoordination
  | territorialManagement | localAdaptation | simplicity
  | gradualProgress | phasedImplementation
  | wasteReduction | resourceRecovery | harmlessTreatment
  deriving DecidableEq

def classificationPrinciples : List ClassificationPolicy :=
  [.governmentPromotion, .universalParticipation, .urbanRuralCoordination,
   .territorialManagement, .localAdaptation, .simplicity]

def implementationSteps : List ClassificationPolicy :=
  [.gradualProgress, .phasedImplementation]

def treatmentGoals : List ClassificationPolicy :=
  [.wasteReduction, .resourceRecovery, .harmlessTreatment]

theorem localAdaptationAndPhasedImplementation :
    ClassificationPolicy.localAdaptation ∈ classificationPrinciples ∧
    ClassificationPolicy.phasedImplementation ∈ implementationSteps ∧
    ClassificationPolicy.harmlessTreatment ∈ treatmentGoals := by
  decide

example : ClassificationPolicy.resourceRecovery ∈ treatmentGoals := by decide
example : ClassificationPolicy.resourceRecovery ∉ implementationSteps := by decide

end LocalLaw.«江苏省».«无锡市».«无锡市生活垃圾分类管理条例».Extra3
