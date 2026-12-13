import Std

/- 《鄂尔多斯市文明行为促进条例》
鄂尔多斯市人民代表大会常务委员会 · 索引公布日 2025-10-14，施行日 2025-10-14
https://flk.npc.gov.cn/detail?id=ff80818199e72c4f019a289f65467eca
-/

namespace LocalLaw.«内蒙古自治区».«鄂尔多斯市».«鄂尔多斯市文明行为促进条例»

/- 原文
第十一条　维护交通秩序，文明安全出行，遵守下列规定：
（一）驾驶机动车行经人行横道时，应当减速行驶，遇行人正在通行时，应当停车避让；
（二）驾驶和乘坐机动车时，不得向车外抛洒物品；
（三）行人通过路口或者横过道路不得嬉戏、低头看手机，遇礼让车辆应当快速安全通过；
（四）机动车在医院、学校、居住（办公）区等噪声敏感区域和敏感时段不鸣喇叭；
（五）机动车和非机动车不得占用盲道、人行道、健走道和消防、医疗急救等公共通道；
（六）停放机动车和非机动车规范有序，服从管理，不得妨碍其他车辆、行人通行；
（七）驾驶机动车通过积水路段时，应当减速慢行，防止积水溅起、妨碍他人；
（八）驾驶非机动车时，应当按照交通信号灯指示通行，不违反规定进入机动车道、人行道行驶，不双手离把或者手中持物，不违反规定载人、载物，不逆向、超速行驶；
（九）不在车道内实施兜售、发送物品等妨碍交通安全的行为；
（十）乘坐公共交通工具，不干扰驾驶员安全行车和抢占座位，主动为老、幼、病、残、孕乘客让座；
（十一）公交车、出租车和网约车驾驶人应当文明待客、规范服务，保持车辆干净整洁，上下客时依规有序停靠，不甩客、欺客和拒载。
-/

/- 第三项路口及横过道路的行人义务。通过路口或者横过道路的行人不得嬉戏或者低头看手机 -/
def pedestrianConductProhibited (atIntersection crossingRoad playing lookingAtPhone : Bool) : Bool :=
  (atIntersection || crossingRoad) && (playing || lookingAtPhone)

theorem crossingPhoneIsProhibited (atIntersection playing : Bool) :
    pedestrianConductProhibited atIntersection true playing true = true := by
  cases atIntersection <;> cases playing <;> decide

example : pedestrianConductProhibited true false true false = true := by decide
example : pedestrianConductProhibited false false true true = false := by decide

/- 原文
第四十一条　违反本条例第十一条第三项规定，行人通过路口或者横过道路嬉戏、低头看手机的，由公安交通管理部门处警告或者50元罚款。
违反本条例第十一条第五项规定，机动车和非机动车占用盲道、人行道、健走道等公共通道的，由城市管理综合执法部门责令改正，并处50元罚款。
违反本条例第十一条第九项规定，在车道内实施兜售、发送物品等妨碍交通安全行为的，由公安交通管理部门处警告或者50元罚款。
-/

/- 第一款行人违规罚款。公安交通管理部门可以警告或处五十元罚款 -/
def pedestrianFineAuthorized (trafficPolice violation : Bool) (amount : Nat) : Prop :=
  trafficPolice = true ∧ violation = true ∧ amount = 50

theorem pedestrianFineAmount (trafficPolice violation : Bool) (amount : Nat)
    (authorized : pedestrianFineAuthorized trafficPolice violation amount) :
    amount = 50 :=
  authorized.2.2

example : pedestrianFineAuthorized true true 50 := by
  unfold pedestrianFineAuthorized
  decide
example : ¬ pedestrianFineAuthorized true true 49 := by
  unfold pedestrianFineAuthorized
  decide

end LocalLaw.«内蒙古自治区».«鄂尔多斯市».«鄂尔多斯市文明行为促进条例»
