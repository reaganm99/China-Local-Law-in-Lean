import Std

/- 《包头市地名管理条例》
包头市人民代表大会常务委员会 · 索引公布日 2026-08-04，施行日 2026-08-15
https://flk.npc.gov.cn/detail?id=ff8081819ff54a6401a056dd5d3c76ff
-/

namespace LocalLaw.«内蒙古自治区».«包头市».«包头市地名管理条例»

/- 原文
第十条　城镇使用小区、街坊、城、花园、村等通名的住宅区，占地面积应当在二万平方米以上，且建筑面积在十万平方米以上，配套有居民物质与文化生活所需公共设施的聚居地；大型小区、城、花园也可以分区称谓。
使用别墅、山庄做通名的住宅区，占地面积应当在一万平方米以上，以二至三层楼为主，配有园林景观、休闲亭台、容积率合理，居住相对独立、环境良好的住宅群。
前款规定外的其他住宅区可以称园、苑、公寓等。
-/

/- 城镇住宅区使用小区、街坊、城、花园、村等通名。占地面积和建筑面积分别达到二万和十万平方米，并配套相应公共设施。 -/
def residentialOrdinaryName (landArea floorArea : Nat) (hasPublicFacilities : Bool) : Bool :=
  decide (20000 ≤ landArea) && (decide (100000 ≤ floorArea) && hasPublicFacilities)

theorem residentialOrdinaryName_floorArea {landArea floorArea : Nat} {facilities : Bool}
    (h : residentialOrdinaryName landArea floorArea facilities = true) :
    100000 ≤ floorArea := by
  have inner := (Bool.and_eq_true_iff.mp h).2
  exact of_decide_eq_true (Bool.and_eq_true_iff.mp inner).1

example : residentialOrdinaryName 20000 100000 true = true := by decide
example : residentialOrdinaryName 20000 99999 true = false := by decide
example : residentialOrdinaryName 20000 100000 false = false := by decide

/- 原文
第十二条　对新建住宅区、建筑（构筑）物的门牌、楼牌号，应当按照下列规定编排：
（一）沿街门牌号，东西走向的街道以东端为起点编排；南北走向的街道以北端为起点编排；其他走向的以偏北端为起点编排。
（二）沿街门牌号，东侧与北侧门为单号，西侧与南侧门为双号。
（三）住宅区内的住宅楼按自东向西或者自北向南的顺序编栋号。建筑物、住宅楼的单元门号按自东向西或者自北向南的顺序编排。
-/

/- 新建住宅区、建筑（构筑）物的沿街门牌号。东西向自东端、南北向自北端、其他走向自偏北端编排。东、北侧取单号，西、南侧取双号。 -/
inductive StreetDirection where
  | eastWest | northSouth | other
  deriving DecidableEq

inductive StreetStart where
  | east | north | northerly
  deriving DecidableEq

inductive DoorSide where
  | east | north | west | south
  deriving DecidableEq

def prescribedStreetStart : StreetDirection → StreetStart
  | .eastWest => .east
  | .northSouth => .north
  | .other => .northerly

def doorParity : DoorSide → Nat
  | .east | .north => 1
  | .west | .south => 0

def streetAddressNumbering (direction : StreetDirection) (start : StreetStart)
    (side : DoorSide) (number : Nat) : Prop :=
  start = prescribedStreetStart direction ∧ number % 2 = doorParity side

theorem streetAddressNumbering_northOdd {direction : StreetDirection}
    {start : StreetStart} {number : Nat}
    (h : streetAddressNumbering direction start .north number) :
    number % 2 = 1 := h.2

example : streetAddressNumbering .northSouth .north .north 3 := by
  unfold streetAddressNumbering
  decide

example : ¬ streetAddressNumbering .eastWest .east .south 3 := by
  unfold streetAddressNumbering
  decide

example : ¬ streetAddressNumbering .other .north .east 3 := by
  unfold streetAddressNumbering
  decide

end LocalLaw.«内蒙古自治区».«包头市».«包头市地名管理条例»
