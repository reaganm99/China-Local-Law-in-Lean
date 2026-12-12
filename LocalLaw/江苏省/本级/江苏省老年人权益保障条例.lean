import Std

/- 《江苏省老年人权益保障条例》
江苏省人民代表大会常务委员会 · 索引公布日 2025-01-14，施行日 2025-01-14
https://flk.npc.gov.cn/detail?id=ff808181927f127601953c21dae01fc7
-/

namespace LocalLaw.«江苏省».«本级».«江苏省老年人权益保障条例»

/- 原文
第十七条　老年人与子女或者其他亲属共同出资购买、建造房屋的，按照出资比例或者约定，依法享有相应的物权。调换、拆迁、改建共有房屋，应当保障老年人享有与子女或者其他亲属同等的权益，并照顾老年人的特殊需要。
居住老年人房屋的成年子女或者其他亲属自租、自购房屋后，老年人不同意其继续居住的，应当迁出。
老年人自有房屋破损的，赡养人应当维修。
-/

/- 成年子女或者其他亲属迁出老年人房屋的义务。适用的居住亲属自租或自购房屋后，老年人不同意其继续居住的，应当迁出。 -/
def moveOutRequired
    (coveredRelativeResides selfRented selfPurchased olderPersonConsents : Bool) : Bool :=
  coveredRelativeResides && (selfRented || selfPurchased) && !olderPersonConsents

theorem consentPrecludesMoveOutDuty
    (coveredRelativeResides selfRented selfPurchased : Bool) :
    moveOutRequired coveredRelativeResides selfRented selfPurchased true = false := by
  simp [moveOutRequired]

example : moveOutRequired true false true false = true := by decide
example : moveOutRequired true false false false = false := by decide

/- 原文
第三十一条　依照本条例规定为老年人提供优待服务的单位，应当采取措施落实对老年人的优待服务，明示优待服务内容，工作人员在提供服务时应当向老年人告知相关优待规定。
依照本条例规定为老年人提供优待服务致使收入减少的，设区的市、县（市、区）人民政府应当给予补助。
-/

/- 提供优待服务致使收入减少时的补助。单位依本条例为老年人提供优待服务且由此减收的，设区的市、县（市、区）人民政府应当给予补助。 -/
def preferentialServiceSubsidyDue
    (providesStatutoryPreference serviceCausedRevenueLoss : Bool) : Bool :=
  providesStatutoryPreference && serviceCausedRevenueLoss

theorem preferentialServiceSubsidyDependsOnRevenueLoss (serviceCausedRevenueLoss : Bool) :
    preferentialServiceSubsidyDue true serviceCausedRevenueLoss =
      serviceCausedRevenueLoss := by
  rfl

example : preferentialServiceSubsidyDue true true = true := by decide
example : preferentialServiceSubsidyDue true false = false := by decide

end LocalLaw.«江苏省».«本级».«江苏省老年人权益保障条例»
