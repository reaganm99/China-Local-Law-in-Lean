import Std

/- 《徐州市生活垃圾管理条例》
徐州市人民代表大会常务委员会 · 索引公布日 2026-08-11，施行日 2026-08-15
https://flk.npc.gov.cn/detail?id=ff8081819ff54a6401a080710edf7160
-/

namespace LocalLaw.«江苏省».«徐州市».«徐州市生活垃圾管理条例»

/- 原文
第十九条　本市推行净菜上市、洁净农副产品进城。
新建面积一万平方米以上的农贸市场、农产品批发市场，应当同步配置果蔬菜皮等有机易腐垃圾就地处理设施。现有面积一万平方米以上的农产品批发市场，应当在本条例实施后三年内完成改造，实现果蔬菜皮等有机易腐垃圾就地处理。
-/

/- 新建市场设施及现有批发市场改造。面积达到一万平方米时，新建农贸或农产品批发市场须同步配置设施，现有农产品批发市场须在条例施行后三年内完成改造以实现就地处理 -/
inductive ProduceMarketKind where
  | farmers | wholesale | other
  deriving DecidableEq

def newProduceMarketComplies (kind : ProduceMarketKind) (areaSqM : Nat)
    (onSiteFacilityInstalledConcurrently : Bool) : Prop :=
  (kind = .farmers ∨ kind = .wholesale) ∧ 10000 ≤ areaSqM →
    onSiteFacilityInstalledConcurrently = true

def existingProduceMarketComplies (kind : ProduceMarketKind) (areaSqM : Nat)
    (retrofitCompletedWithinThreeYears onSiteTreatmentAchieved : Bool) : Prop :=
  kind = .wholesale ∧ 10000 ≤ areaSqM →
    retrofitCompletedWithinThreeYears = true ∧ onSiteTreatmentAchieved = true

theorem atAreaThresholdRequiresFacilityAndTimelyRetrofit :
    ¬ newProduceMarketComplies .farmers 10000 false ∧
    ¬ newProduceMarketComplies .wholesale 10000 false ∧
    ¬ existingProduceMarketComplies .wholesale 10000 false true := by
  unfold newProduceMarketComplies existingProduceMarketComplies
  decide

example : newProduceMarketComplies .wholesale 9999 false := by
  unfold newProduceMarketComplies
  decide

example : existingProduceMarketComplies .wholesale 10000 true true := by
  unfold existingProduceMarketComplies
  decide

example : ¬ existingProduceMarketComplies .wholesale 10000 true false := by
  unfold existingProduceMarketComplies
  decide

example : existingProduceMarketComplies .farmers 10000 false false := by
  unfold existingProduceMarketComplies
  decide

/- 原文
第三十二条　生活垃圾处理单位应当按照有关规定和技术规范处理生活垃圾，并遵守下列规定：
（一）按照规定配备管理、操作人员和生活垃圾处理设施、设备，保证设施、设备正常运行；
（二）对接收的生活垃圾进行分类处理；
（三）如实计量、记录每日接收、处置生活垃圾的来源、数量、类别等信息，并录入生活垃圾管理信息系统；
（四）法律、法规规定的有关生活垃圾处理的其他要求。
-/

/- 处理单位的日常计量、记录及信息系统录入。就第三项列明的来源、数量、类别，须如实计量和记录每日接收及处置信息，并录入生活垃圾管理信息系统 -/
structure DailyWasteReporting where
  accuratelyMeasuredAndRecorded : Bool
  receivedSourceQuantityAndCategoryRecorded : Bool
  disposedSourceQuantityAndCategoryRecorded : Bool
  enteredInManagementSystem : Bool

def compliesWithDailyWasteReporting (report : DailyWasteReporting) : Bool :=
  report.accuratelyMeasuredAndRecorded &&
    report.receivedSourceQuantityAndCategoryRecorded &&
    report.disposedSourceQuantityAndCategoryRecorded &&
    report.enteredInManagementSystem

theorem dailyRecordsAloneAreInsufficient (report : DailyWasteReporting)
    (missingEntry : report.enteredInManagementSystem = false) :
    compliesWithDailyWasteReporting report = false := by
  simp [compliesWithDailyWasteReporting, missingEntry]

example : compliesWithDailyWasteReporting ⟨true, true, true, true⟩ = true := by
  decide

example : compliesWithDailyWasteReporting ⟨true, true, false, true⟩ = false := by
  decide

example : compliesWithDailyWasteReporting ⟨true, true, true, false⟩ = false := by
  decide

end LocalLaw.«江苏省».«徐州市».«徐州市生活垃圾管理条例»
