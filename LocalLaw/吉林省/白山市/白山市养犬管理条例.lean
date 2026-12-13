import Std

/- 《白山市养犬管理条例》
白山市人民代表大会常务委员会 · 索引公布日 2020-03-24，施行日 2020-05-01
https://flk.npc.gov.cn/detail?id=ff80808172b5f6e30172dfac878c1577
-/

namespace LocalLaw.«吉林省».«白山市».«白山市养犬管理条例»

/- 原文
第二十条　禁止携带犬只进入下列场所：
（一）医院、药店、诊所、康养机构、老年人室内活动场所；
（二）托幼机构、学校、少年宫以及青少年活动的其他场所；
（三）体育健身场馆、博物馆、图书馆、影剧院等公共文化娱乐场所；
（四）出租车以外的公共交通工具及其候车室；
（五）文物保护单位；
（六）餐饮场所、商场、宾馆、室内农贸市场；
（七）法律法规规定的其他场所。
-/

/- 列举场所的禁入规则。以场所类别和是否为出租车区分禁入范围。 -/
inductive DogEntryVenue where
  | healthOrElderCare | youth | cultureOrSport
  | publicVehicle (taxi : Bool) | nonTaxiWaitingRoom
  | protectedRelic | indoorCommerceOrDining | other (prohibitedByLaw : Bool)

def art20ListedProhibition : DogEntryVenue → Bool
  | .publicVehicle taxi => !taxi
  | .other prohibitedByLaw => prohibitedByLaw
  | _ => true

theorem art20_public_transport (taxi : Bool) :
    art20ListedProhibition (.publicVehicle taxi) = true ↔ taxi = false := by
  cases taxi <;> decide

example : art20ListedProhibition .nonTaxiWaitingRoom = true := by decide
example : art20ListedProhibition (.publicVehicle true) = false := by decide

/- 原文
第三十一条　违反本条例规定，单位饲养犬只或个人饲养烈性犬只、大型犬只的，由公安机关没收犬只。
违反本条例规定，个人饲养犬只超过限养数量的，由公安机关责令限期改正；逾期拒不改正的，没收超过限养数量的犬只。
-/

/- 个人超额饲养的分段处理。以个人饲养数量和限养数量的差额表示应改正的超额部分，逾期拒不改正时没收超额部分。 -/
def art31ExcessToCorrect (kept limit : Nat) : Nat := kept - limit

def art31ExcessToConfiscate (kept limit : Nat)
    (refusedAfterDeadline : Bool) : Nat :=
  if refusedAfterDeadline then art31ExcessToCorrect kept limit else 0

theorem art31_confiscates_excess_after_refusal (kept limit : Nat)
    (exceeds : limit < kept) (refusedAfterDeadline : Bool) :
    0 < art31ExcessToConfiscate kept limit refusedAfterDeadline ↔
      refusedAfterDeadline = true := by
  cases refusedAfterDeadline <;> simp [art31ExcessToConfiscate, art31ExcessToCorrect]
  omega

example : art31ExcessToConfiscate 4 2 true = 2 := by decide
example : art31ExcessToConfiscate 4 2 false = 0 := by decide
example : art31ExcessToConfiscate 2 2 true = 0 := by decide

/- 原文
第三十八条　本条例实施前饲养的犬只，养犬人应当于本条例实施之日起六十日内依法办理养犬登记。
本条例实施前饲养超过限养数量的犬只或者饲养的烈性犬只、大型犬只，养犬人应当于本条例实施之日起六十日内自行处理。
-/

/- 实施前饲养犬只的自行处理期限。对实施前饲养的超额犬只、烈性犬只或者大型犬只，自实施之日起六十日内自行处理。 -/
def art38TimelyDisposition (keptBefore excess fierce large : Bool) (day : Nat) : Bool :=
  keptBefore && (excess || fierce || large) && decide (1 ≤ day ∧ day ≤ 60)

theorem art38_sixtieth_day (keptBefore excess fierce large : Bool) :
    art38TimelyDisposition keptBefore excess fierce large 60 =
      (keptBefore && (excess || fierce || large)) := by
  simp [art38TimelyDisposition]

example : art38TimelyDisposition true false false true 60 = true := by decide
example : art38TimelyDisposition true true false false 61 = false := by decide
example : art38TimelyDisposition false true false false 60 = false := by decide

end LocalLaw.«吉林省».«白山市».«白山市养犬管理条例»
