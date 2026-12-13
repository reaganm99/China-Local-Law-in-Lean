import Std

/- 《葫芦岛市电动自行车管理条例》
葫芦岛市人民代表大会常务委员会 · 索引公布日 2022-05-10，施行日 2022-09-01
https://flk.npc.gov.cn/detail?id=ff80818181669d2401816b0b79611e3a
-/

namespace LocalLaw.«辽宁省».«葫芦岛市».«葫芦岛市电动自行车管理条例»

/- 原文
第二十八条　禁止在下列区域停放电动自行车：
（一）机动车道、非机动车道、盲道、人行道的禁止停放区域；
（二）消防通道、疏散通道、安全出口等专用通道；
（三）建筑物首层门厅、共用走道、楼梯间等共用部位；
（四）其他公共场所禁止停放区域。
禁止电动自行车进入载人电梯。
-/

/- 电动自行车停放及载人电梯通行。禁止在所列区域停放，也禁止进入载人电梯 -/
def electricBicycleViolatesArticle28
    (parks inProhibitedParkingArea entersPassengerElevator : Bool) : Bool :=
  (parks && inProhibitedParkingArea) || entersPassengerElevator

theorem parkingViolationIndependentOfElevator (entersPassengerElevator : Bool) :
    electricBicycleViolatesArticle28 true true entersPassengerElevator = true := by
  rfl

example : electricBicycleViolatesArticle28 false true true = true := by decide
example : electricBicycleViolatesArticle28 true false false = false := by decide

/- 原文
第四十一条　违反本条例规定，有下列行为之一的，由公安机关交通管理部门责令改正，按照下列规定处罚：
（一）超过注册登记期限，驾驶未经注册登记的电动自行车上道路行驶的，通知当事人办理注册登记，处五十元罚款；
（二）驾驶已经注册登记的电动自行车上道路行驶时未悬挂号牌的，处二十元罚款；
（三）电动自行车驾驶人、乘坐人未佩戴安全头盔的，处警告，可以并处二十元罚款；
（四）成年人驾驶电动自行车搭载超过十二周岁人员或者搭载六周岁以下未成年人未使用安全座椅的，处三十元罚款；
（五）十六周岁以上的未成年人驾驶电动自行车载人，拒不改正的，处警告；
（六）驾驶电动自行车牵引动物或者不使用容器搭载动物的，处二十元罚款；
（七）驾驶电动自行车浏览、使用手持电话或其他电子通讯设备的，处二十元罚款；
（八）驾驶拼装、改装、加装的电动自行车上道路行驶的，处五十元罚款；
（九）驾驶不符合强制性国家标准的电动自行车上道路行驶的，处五十元罚款；
（十）使用伪造、变造、其他电动自行车号牌、行驶证的，收缴伪造、变造、冒用的号牌、行驶证，处五十元罚款；
（十一）电动自行车所有人以欺骗等不正当手段取得电动自行车注册登记的，撤销注册登记，收缴号牌、行驶证，处五十元罚款.
-/

/- 第四项的罚款门槛。成年人驾驶电动自行车搭载超过十二周岁人员，或者搭载六周岁以下未成年人且未用安全座椅，处三十元罚款 -/
def thirtyYuanPassengerFine (adultRider : Bool) (passengerAge : Nat) (usedSafetySeat : Bool) : Prop :=
  adultRider = true ∧ (12 < passengerAge ∨ (passengerAge ≤ 6 ∧ usedSafetySeat = false))

theorem ageBandAvoidsPassengerFine (adultRider usedSafetySeat : Bool) (age : Nat)
    (lower : 6 < age) (upper : age ≤ 12) :
    ¬thirtyYuanPassengerFine adultRider age usedSafetySeat := by
  intro fine
  exact fine.2.elim (Nat.not_lt_of_ge upper) (fun young => (Nat.not_le_of_gt lower) young.1)

example : thirtyYuanPassengerFine true 6 false := by
  unfold thirtyYuanPassengerFine
  decide

example : thirtyYuanPassengerFine true 13 true := by
  unfold thirtyYuanPassengerFine
  decide

example : ¬thirtyYuanPassengerFine true 6 true := by
  unfold thirtyYuanPassengerFine
  decide

example : ¬thirtyYuanPassengerFine true 12 false := by
  unfold thirtyYuanPassengerFine
  decide

end LocalLaw.«辽宁省».«葫芦岛市».«葫芦岛市电动自行车管理条例»
