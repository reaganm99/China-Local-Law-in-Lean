import Std

/-!
《宜昌市养犬管理条例》 · 2022年10月28日通过，2022年11月25日湖北省人大常委会批准
https://flk.npc.gov.cn/detail?id=ff808181842c261c01857a6e01dc228e

第11条　已经取得免疫证明的，养犬人应在免疫有效期届满前再次为犬只接种狂犬病疫苗。

以已取得免疫证明的犬只为对象，并以同一时间基准表示再次接种和免疫有效期届满的时点。
-/

namespace LocalLaw.«湖北省».«宜昌市».«养犬管理»

/- 原文 · 第十一条（全文）
第十一条  本市依法实行犬只狂犬病强制免疫制度。养犬人应当在犬只出生满九十日起十五日内到农业农村部门确定的动物狂犬病免疫接种点接种狂犬病疫苗，并领取免疫证明。已经取得免疫证明的，养犬人应当在免疫有效期届满前，再次对犬只接种疫苗。
农业农村部门应当合理设置动物狂犬病免疫接种点，指导、督促动物狂犬病免疫接种点建立犬只免疫数据库，及时汇总、整理犬只免疫信息。
禁止饲养未经狂犬病免疫的犬只。
-/
def renewalTimely (vaccinationTime expiryTime : Nat) : Prop :=
  vaccinationTime < expiryTime

theorem renewal_at_expiry_is_late (expiryTime : Nat) :
    ¬ renewalTimely expiryTime expiryTime := by
  simp [renewalTimely]

example : renewalTimely 99 100 := by unfold renewalTimely; decide
example : ¬ renewalTimely 100 100 := by unfold renewalTimely; decide
example : ¬ renewalTimely 101 100 := by unfold renewalTimely; decide

end LocalLaw.«湖北省».«宜昌市».«养犬管理»


/- 《宜昌市养犬管理条例》
宜昌市人民代表大会常务委员会 · 索引公布日 2022-12-08，施行日 2023-03-01
https://flk.npc.gov.cn/detail?id=ff808181842c261c01857a6e01dc228e
-/

namespace LocalLaw.«湖北省».«宜昌市».«宜昌市养犬管理条例».Extra22

/- 原文
第二十二条　犬只死亡的，养犬人、动物经营机构、动物诊疗机构、犬只收容场所应当按照国家有关动物防疫规定做好病死犬、病害犬的无害化处理，或者委托无害化处理场所收集和处理，不得随意丢弃。
-/

/- 部分建模：犬只死亡前提、四类法定责任主体与禁止随意丢弃。犬只死亡后，养犬人、动物经营机构、动物诊疗机构、犬只收容场所属于本条责任主体，对其适用不得随意丢弃的规定。 -/
inductive Actor where
  | dogKeeper
  | animalBusiness
  | animalClinic
  | dogShelter
  | other
  deriving DecidableEq

def isResponsibleActor : Actor → Bool
  | .dogKeeper | .animalBusiness | .animalClinic | .dogShelter => true
  | .other => false

def arbitraryDiscardViolates (dogDied : Bool) (actor : Actor)
    (discardedArbitrarily : Bool) : Bool :=
  dogDied && isResponsibleActor actor && discardedArbitrarily

theorem arbitraryDiscardViolates_iff (dogDied : Bool) (actor : Actor)
    (discardedArbitrarily : Bool) :
    arbitraryDiscardViolates dogDied actor discardedArbitrarily = true ↔
      dogDied = true ∧ isResponsibleActor actor = true ∧ discardedArbitrarily = true := by
  cases dogDied <;> cases actor <;> cases discardedArbitrarily <;> decide

example : arbitraryDiscardViolates true .dogKeeper true = true := rfl
example : arbitraryDiscardViolates true .animalBusiness true = true := rfl
example : arbitraryDiscardViolates true .animalClinic true = true := rfl
example : arbitraryDiscardViolates true .dogShelter true = true := rfl
example : arbitraryDiscardViolates true .other true = false := rfl
example : arbitraryDiscardViolates false .dogKeeper true = false := rfl
example : arbitraryDiscardViolates true .dogKeeper false = false := rfl

end LocalLaw.«湖北省».«宜昌市».«宜昌市养犬管理条例».Extra22
