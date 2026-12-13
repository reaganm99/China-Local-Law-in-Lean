import Std

/- 《蚌埠市养犬管理条例》
蚌埠市人民代表大会常务委员会 · 索引公布日 2022-10-08，施行日 2022-10-08
https://flk.npc.gov.cn/detail?id=ff808181844232f701844f8f4dfc3573
-/

namespace LocalLaw.«安徽省».«蚌埠市».«蚌埠市养犬管理条例»

/- 原文
第二十七条　个人养犬的，每户限养一只。
禁止个人饲养烈性犬。
禁止个人饲养大型犬，但盲人饲养的导盲犬和肢体重度残疾人饲养的扶助犬除外。
大型犬的标准和烈性犬的名录由市公安部门会同农业农村部门确定，并向社会公布。
-/

/- 个人每户限养及犬只类别。每户至多养一只，个人禁止饲养烈性犬，大型犬仅有条文规定的导盲犬和扶助犬例外。 -/
def meetsPersonalDogKeepingLimits (dogCount : Nat)
    (keepsFierceDog keepsNonExemptLargeDog : Bool) : Prop :=
  dogCount ≤ 1 ∧ keepsFierceDog = false ∧ keepsNonExemptLargeDog = false

def isExemptLargeDog
    (guideDogKeptByBlindPerson assistanceDogKeptBySeverelyPhysicallyDisabledPerson : Bool) :
    Bool :=
  guideDogKeptByBlindPerson || assistanceDogKeptBySeverelyPhysicallyDisabledPerson

theorem oneEligibleLargeDogMeetsLimits (guideDog assistanceDog : Bool)
    (h : isExemptLargeDog guideDog assistanceDog = true) :
    meetsPersonalDogKeepingLimits 1 false (!isExemptLargeDog guideDog assistanceDog) := by
  rw [h]
  unfold meetsPersonalDogKeepingLimits
  decide

example : meetsPersonalDogKeepingLimits 1 false (!isExemptLargeDog false true) := by
  unfold meetsPersonalDogKeepingLimits
  decide
example : ¬ meetsPersonalDogKeepingLimits 2 false false := by
  unfold meetsPersonalDogKeepingLimits
  decide
example : ¬ meetsPersonalDogKeepingLimits 1 true false := by
  unfold meetsPersonalDogKeepingLimits
  decide

end LocalLaw.«安徽省».«蚌埠市».«蚌埠市养犬管理条例»


/- 《蚌埠市养犬管理条例》
蚌埠市人民代表大会常务委员会 · 索引公布日 2022-10-08，施行日 2022-10-08
https://flk.npc.gov.cn/detail?id=ff808181844232f701844f8f4dfc3573
-/

namespace LocalLaw.«安徽省».«蚌埠市».«蚌埠市养犬管理条例».Extra10

/- 原文
第十条　对饲养的犬只依法实行狂犬病免疫制度。初生幼犬三月龄时进行狂犬病初次免疫，十二月龄时进行第二次免疫，以后每十二个月免疫一次。
养犬人应当按照免疫时限规定携带犬只到动物诊疗机构接种狂犬病疫苗，取得犬只免疫证。
狂犬病疫苗和免疫接种费用由养犬人承担。
-/

/- 第三款费用承担。养犬人承担狂犬病疫苗和免疫接种费用 -/
inductive DogExpense where
  | rabiesVaccine | rabiesVaccination | other
  deriving DecidableEq

def keeperBearsCost : DogExpense → Bool
  | .rabiesVaccine | .rabiesVaccination => true
  | .other => false

theorem keeperBearsBothCosts :
    keeperBearsCost .rabiesVaccine = true ∧ keeperBearsCost .rabiesVaccination = true :=
  ⟨rfl, rfl⟩

example : keeperBearsCost .rabiesVaccination = true := by decide
example : keeperBearsCost .other = false := by decide

end LocalLaw.«安徽省».«蚌埠市».«蚌埠市养犬管理条例».Extra10
