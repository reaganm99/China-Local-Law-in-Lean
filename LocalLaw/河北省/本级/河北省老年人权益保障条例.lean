import Std

/- 《河北省老年人权益保障条例》
河北省人民代表大会常务委员会 · 索引公布日 2018-09-20，施行日 2018-12-01
https://flk.npc.gov.cn/detail?id=2c90e5b9688824190168a71f06060860
-/

namespace LocalLaw.«河北省».«本级».«河北省老年人权益保障条例»

/- 原文
第二条　本条例所称老年人是指六十周岁以上的公民。
-/

/- 适用定义。年满六十周岁的公民属于条例所称老年人 -/
def elderlyCitizen (citizen : Bool) (age : Nat) : Bool :=
  citizen && decide (60 ≤ age)

theorem elderlyCitizenBoundary :
    elderlyCitizen true 60 = true ∧ elderlyCitizen true 59 = false ∧
    (∀ age, elderlyCitizen false age = false) := by
  refine ⟨rfl, rfl, ?_⟩
  intro age
  rfl

example : elderlyCitizen true 61 = true := rfl
example : elderlyCitizen false 80 = false := rfl

/- 原文
第十二条　赡养人应当在经济上供养老年人，保证老年人的生活水平不低于赡养人家庭成员的平均水平。对无经济收入或者低收入的老年人，应当按月或者按约定时间给付赡养费或者必需的生活物品。
-/

/- 经济供养与给付。生活水平不得低于赡养人家庭成员平均水平，无经济收入或低收入的老人还须依规定定期给付赡养费或必需生活物品 -/
def economicSupportCompliant (elderLevel familyMean : Nat)
    (noIncome lowIncome monthly agreedTime allowance essentials : Bool) : Bool :=
  decide (familyMean ≤ elderLevel) &&
    (!(noIncome || lowIncome) || ((monthly || agreedTime) && (allowance || essentials)))

theorem supportFloorAndAgreedGoods (elderLevel familyMean : Nat) :
    (elderLevel < familyMean →
      economicSupportCompliant elderLevel familyMean true false true false true false = false) ∧
    (familyMean ≤ elderLevel →
      economicSupportCompliant elderLevel familyMean false true false true false true = true) := by
  constructor
  · intro below
    simp [economicSupportCompliant, Nat.not_le_of_lt below]
  · intro meets
    simp [economicSupportCompliant, meets]

example : economicSupportCompliant 5 5 false true false true false true = true := rfl
example : economicSupportCompliant 5 5 true false false false true false = false := rfl

end LocalLaw.«河北省».«本级».«河北省老年人权益保障条例»
