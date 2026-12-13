import Std

/- 《太原市农民专业合作社条例》
太原市人民代表大会常务委员会 · 施行日 2011-05-01
https://flk.npc.gov.cn/detail?id=4028abcc61277793016128170abc57a6
-/

namespace LocalLaw.«山西省».«太原市».«太原市农民专业合作社条例»

/- 原文
第十一条　农民专业合作社成员入社不设最低出资额限制。以非货币财产出资的，不需要提供验资证明。
农民在土地承包期内未改变土地用途的，可以用其土地承包经营权的预期收益作价出资加入农民专业合作社，或者设立相应的土地流转合作社。以土地承包经营权出资的，出资年限不得超过土地承包期剩余年限。
-/

/- 土地承包经营权出资。以土地承包经营权预期收益作价时，土地用途须保持不变，出资年限不得超过承包期剩余年限。 -/
def landContributionConditions (withinContract unchangedUse : Bool)
    (contributionYears remainingYears : Nat) : Prop :=
  withinContract = true ∧ unchangedUse = true ∧ contributionYears ≤ remainingYears

theorem landContributionAtRemainingTerm (years : Nat) :
    landContributionConditions true true years years :=
  ⟨rfl, rfl, Nat.le_refl _⟩

example : landContributionConditions true true 4 4 := by
  unfold landContributionConditions
  decide

example : ¬ landContributionConditions true true 5 4 := by
  unfold landContributionConditions
  decide

example : ¬ landContributionConditions true false 3 4 := by
  unfold landContributionConditions
  decide

/- 原文
第十二条　农民专业合作社的成员主体为农民。农民专业合作社应当有五名以上成员，其中农民至少应当占成员总数的百分之八十。
农民专业合作社成员资格条件不受地域限制。农民可以跨区域加入农民专业合作社，也可以加入多个农民专业合作社。
鼓励公民以及从事与农民专业合作社业务直接有关的生产经营活动的企业、事业单位或者社会团体依法参办农民专业合作社。
-/

/- 合作社成员人数和农民成员比例。成员至少五名，其中农民至少占成员总数的百分之八十。 -/
def memberComposition (members farmers : Nat) : Prop :=
  5 ≤ members ∧ farmers ≤ members ∧ 4 * members ≤ 5 * farmers

theorem memberCompositionAtExactShare (members farmers : Nat)
    (enoughMembers : 5 ≤ members) (validCount : farmers ≤ members)
    (exactShare : 4 * members = 5 * farmers) :
    memberComposition members farmers :=
  ⟨enoughMembers, validCount, Nat.le_of_eq exactShare⟩

example : memberComposition 5 4 := by
  unfold memberComposition
  decide

example : ¬ memberComposition 5 3 := by
  unfold memberComposition
  decide

example : ¬ memberComposition 4 4 := by
  unfold memberComposition
  decide

end LocalLaw.«山西省».«太原市».«太原市农民专业合作社条例»


/- 《太原市农民专业合作社条例》
太原市人民代表大会常务委员会 · 施行日 2011-05-01
https://flk.npc.gov.cn/detail?id=4028abcc61277793016128170abc57a6
-/

namespace LocalLaw.«山西省».«太原市».«太原市农民专业合作社条例».Extra3

/- 原文
第三条　农民专业合作社是在农村家庭承包经营基础上，同类农产品的生产经营者或者同类农业生产经营服务的提供者、利用者，自愿联合、民主管理的互助性经济组织。
-/

/- 全文。农民合作社以家庭承包经营为基础，同类主体自愿联合、民主管理、互助经营。 -/
def cooperativeDefinition3 (familyContracting similarProducts similarFarmServices voluntary democratic mutualAid : Bool) : Bool := familyContracting && (similarProducts || similarFarmServices) && voluntary && democratic && mutualAid
theorem cooperativeDefinition3Positive : cooperativeDefinition3 true false true true true true = true := rfl
example : cooperativeDefinition3 true false true true true true = true := rfl
example : cooperativeDefinition3 true false true true false true = false := rfl

end LocalLaw.«山西省».«太原市».«太原市农民专业合作社条例».Extra3
