import Std

/- 《双鸭山市文明行为促进条例》
双鸭山市人民代表大会常务委员会 · 索引公布日 2023-09-04，施行日 2023-10-01
https://flk.npc.gov.cn/detail?id=ff8081818a1cb709018ab1645efd5d08
-/

namespace LocalLaw.«黑龙江省».«双鸭山市».«双鸭山市文明行为促进条例»

/- 原文
第十七条　在保护生态环境方面，遵守下列规定：
（一）优先使用节能和可循环利用产品，减少使用塑料制品和一次性用品，节约资源、减少垃圾的产生，分类投放生活垃圾；
（二）爱护花草树木，不乱刻画，不得擅自移栽、攀折、采摘；
（三）爱护野生动物，不得违法猎捕、买卖、食用野生动物及其制品；
（四）应当遵守的其他生态环境文明规范。
-/

/- 第（一）项生活垃圾分类。投放生活垃圾时应分类投放 -/
def householdDisposalComplies (disposes sorted : Bool) : Prop :=
  disposes = true → sorted = true

theorem unsortedHouseholdDisposalViolates : ¬ householdDisposalComplies true false := by
  intro h
  cases h rfl

example : householdDisposalComplies true true := fun _ => rfl
example : ¬ householdDisposalComplies true false := unsortedHouseholdDisposalViolates

/- 原文
第三十一条　行人违反本条例第十条第（五）项规定，通过马路时浏览手机等电子设备的，由县级以上公安机关交通管理部门责令改正，予以警告；拒不改正的，处以五十元罚款。
-/

/- 过马路浏览电子设备的罚款。罚款以过马路浏览电子设备且拒不改正为条件 -/
def crossingFine (browsedWhileCrossing refusedCorrection : Bool) : Nat :=
  if browsedWhileCrossing && refusedCorrection then 50 else 0

theorem fineForRefusingCrosswalkCorrection (browsedWhileCrossing refusedCorrection : Bool) :
    crossingFine browsedWhileCrossing refusedCorrection = 50 ↔
      browsedWhileCrossing = true ∧ refusedCorrection = true := by
  cases browsedWhileCrossing <;> cases refusedCorrection <;> decide

example : crossingFine true true = 50 := rfl
example : crossingFine true false = 0 := rfl

end LocalLaw.«黑龙江省».«双鸭山市».«双鸭山市文明行为促进条例»


/- 《双鸭山市文明行为促进条例》
双鸭山市人民代表大会常务委员会 · 索引公布日 2023-09-04，施行日 2023-10-01
https://flk.npc.gov.cn/detail?id=ff8081818a1cb709018ab1645efd5d08
-/

namespace LocalLaw.«黑龙江省».«双鸭山市».«双鸭山市文明行为促进条例».Extra21

/- 原文
第二十一条　鼓励和支持参与扶贫、扶老、助残、助学、赈灾、疫情防控、环境保护等慈善公益活动，保护慈善公益活动当事人的合法权益。
-/

/- 慈善公益活动和权益保护。鼓励和支持参与慈善公益活动，保护活动当事人的合法权益。活动是否属于条文所指慈善公益活动由事实输入。 -/
structure CharityArticleEffects where
  encouragesParticipation : Bool
  supportsParticipation : Bool
  protectsRights : Bool

def charityArticleEffects
    (coveredActivity activityParty lawfulRight : Bool) : CharityArticleEffects :=
  ⟨coveredActivity, coveredActivity, coveredActivity && activityParty && lawfulRight⟩

theorem charitable_activity_participation_and_rights :
    (charityArticleEffects true true true).encouragesParticipation = true ∧
    (charityArticleEffects true true true).supportsParticipation = true ∧
    (charityArticleEffects true true true).protectsRights = true := by decide

example : (charityArticleEffects true true true).protectsRights = true := by decide
example : (charityArticleEffects true false true).protectsRights = false := by decide
example : (charityArticleEffects true true false).protectsRights = false := by decide
example : (charityArticleEffects false true true).supportsParticipation = false := by decide

end LocalLaw.«黑龙江省».«双鸭山市».«双鸭山市文明行为促进条例».Extra21
