import Std

/- 《衢州市农村住房建设管理条例》
衢州市人民代表大会常务委员会 · 索引公布日 2021-01-05，施行日 2021-07-01
https://flk.npc.gov.cn/detail?id=ff808081774c7a3d01776c46a9d315ed
-/

namespace LocalLaw.«浙江省».«衢州市».«衢州市农村住房建设管理条例»

/- 原文
第八条　县、乡（镇）国土空间规划应当对农村住房建设区域实行分类管控，划分下列区域：— 3 —
（一）可以办理宅基地用地审批、乡村建设规划许可的适建区域；
（二）不得新增村庄建设用地，允许原拆原建和利用村内闲置宅基地新建农村住房的限建区域；
（三）不得新建、改建、扩建农村住房的禁建区域。
-/

/- 第八条第二项。限建区域不得新增村庄建设用地，可原拆原建或利用村内闲置宅基地新建。 -/
inductive RestrictedHousingRoute where
  | rebuildInPlace
  | buildOnIdleVillageHomestead
  | other

def permittedRestrictedRoute (addsVillageConstructionLand : Bool)
    (route : RestrictedHousingRoute) : Bool :=
  !addsVillageConstructionLand &&
    match route with
    | .rebuildInPlace | .buildOnIdleVillageHomestead => true
    | .other => false

theorem restricted_zone_rejects_added_land (route : RestrictedHousingRoute) :
    permittedRestrictedRoute true route = false := rfl

example : permittedRestrictedRoute false .buildOnIdleVillageHomestead = true := rfl
example : permittedRestrictedRoute false .other = false := rfl
example : permittedRestrictedRoute true .rebuildInPlace = false := rfl

/- 原文
第二十条　新建、改建、扩建的一户一宅自建房建筑层数不得超过三层，建筑檐口高度不得超过十米。架空层层高超过二百二十厘米的按一层计算。
农村村民不得在宅基地用地审批范围以外建设围墙。在宅基地用地审批范围以内确有需要建设围墙的，应当根据村庄规划和村庄设计等要求，在申请宅基地用地审批和乡村建设规划许可时提供围墙施工方案。围墙应当采用通透式或者绿篱式，高度不得超过一百五十厘米，不得损害他人合法权益和公共利益。— 9 —
-/

/- 第二十条第一款。一户一宅自建房的计入层数最多为三层，檐口最多十米；架空层超过二百二十厘米才计为一层。 -/
def countedRuralFloors (ordinaryFloors openFloorCm : Nat) : Nat :=
  ordinaryFloors + (if openFloorCm > 220 then 1 else 0)

def withinRuralHousingLimits (ordinaryFloors openFloorCm eavesCm : Nat) : Bool :=
  decide (countedRuralFloors ordinaryFloors openFloorCm ≤ 3) &&
    decide (eavesCm ≤ 1000)

theorem counted_open_floor_exceeds_three (openFloorCm : Nat) (h : openFloorCm > 220) :
    withinRuralHousingLimits 3 openFloorCm 1000 = false := by
  simp [withinRuralHousingLimits, countedRuralFloors, h]

example : withinRuralHousingLimits 3 220 1000 = true := rfl
example : withinRuralHousingLimits 3 221 1000 = false := rfl
example : withinRuralHousingLimits 2 221 1000 = true := rfl
example : withinRuralHousingLimits 2 220 1001 = false := rfl

end LocalLaw.«浙江省».«衢州市».«衢州市农村住房建设管理条例»


/- 《衢州市农村住房建设管理条例》
衢州市人民代表大会常务委员会 · 索引公布日 2021-01-05，施行日 2021-07-01
https://flk.npc.gov.cn/detail?id=ff808081774c7a3d01776c46a9d315ed
-/

namespace LocalLaw.«浙江省».«衢州市».«衢州市农村住房建设管理条例».Extra12

/- 原文
第十二条　下列区域不得建设农村住房：
（一）永久基本农田；— 5 —
（二）地质灾害危险区；
（三）饮用水水源一级保护区；
（四）风景名胜区核心景区；
（五）河道管理范围；
（六）法律、法规规定的其他不得进行农村住房建设区域。
-/

/- 农村住房的选址禁建条件。任一列明的区域属性成立即可触发本条选址禁建。 -/
def ruralHousingSiteProhibited (basicFarmland geologicalHazard waterSourceCore scenicCore riverManagement otherLegalBan : Bool) : Bool :=
  basicFarmland || geologicalHazard || waterSourceCore || scenicCore || riverManagement || otherLegalBan

theorem river_management_area_precludes_construction (f g w s o : Bool) :
    ruralHousingSiteProhibited f g w s true o = true := by
  simp [ruralHousingSiteProhibited]

example : ruralHousingSiteProhibited true false false false false false = true := rfl
example : ruralHousingSiteProhibited false false false false false false = false := rfl

/- 原文
第四十三条　农村危险住房的治理，依照《浙江省房屋使用安全管理条例》的规定执行。
-/

/- 农村危险住房治理的法源衔接。属于农村住房且属于危险住房时，治理依照《浙江省房屋使用安全管理条例》。 -/
inductive HousingGovernanceReference where
  | zhejiangBuildingUseSafetyRegulation
  deriving DecidableEq

def ruralHousingGovernanceReference (rural dangerous : Bool) : Option HousingGovernanceReference :=
  if rural && dangerous then some .zhejiangBuildingUseSafetyRegulation else none

theorem ordinary_rural_housing_outside_referral :
    ruralHousingGovernanceReference true false = none := rfl

example : ruralHousingGovernanceReference true true = some .zhejiangBuildingUseSafetyRegulation := rfl
example : ruralHousingGovernanceReference false true = none := rfl

end LocalLaw.«浙江省».«衢州市».«衢州市农村住房建设管理条例».Extra12
