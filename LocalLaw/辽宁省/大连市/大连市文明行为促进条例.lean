import Std

/- 《大连市文明行为促进条例》
大连市人民代表大会常务委员会 · 索引公布日 2024-10-09，施行日 2024-10-09
https://flk.npc.gov.cn/detail?id=ff808181927f127601932ad3246c5350
-/

namespace LocalLaw.«辽宁省».«大连市».«大连市文明行为促进条例»

/- 原文
第十三条　倡导公民文明生活，自觉遵守下列行为规范：
（一）践行绿色、低碳的生活方式；
（二）节约水、电、油、气等资源；
（三）避免过度包装，减少塑料制品和一次性餐具使用；
（四）减少生活垃圾产生量，主动将生活垃圾按照垃圾分类规范要求，分别投放到相应的分类收集容器内；
（五）文明用餐，杜绝浪费；
（六）移风易俗，文明举办节庆、婚丧事宜，不搞烧香烧纸等封建迷信活动；
（七）保护并合理使用住宅小区内共用设施和场所，不得占用、堵塞、封闭疏散通道、安全出口等公共区域；
（八）住宅小区内，车辆应当按位停放，不占用、堵塞消防车通道或者妨碍他人通行；
（九）携犬出户应当挂犬牌、束犬链，由完全民事行为能力人牵领，主动避让他人。犬只在户外排泄的粪便即时清除。不在城市市区（含县人民政府所在地的建制镇）内养烈性犬、大型犬；
（十）其他文明生活的行为。
-/

/- 携犬出户牵领规范。携犬出户应同时挂犬牌、束犬链、由完全民事行为能力人牵领并主动避让他人 -/
def outdoorDogHandling (tag leash fullyCapableHandler yieldsToOthers : Bool) : Bool :=
  leash && tag && fullyCapableHandler && yieldsToOthers

theorem outdoorDogHandlingNeedsLeash (tag handler yields : Bool) :
    outdoorDogHandling tag false handler yields = false := rfl

example : outdoorDogHandling true true true true = true := rfl
example : outdoorDogHandling true true false true = false := rfl

/- 原文
第十四条　倡导公民文明出行，自觉遵守下列行为规范：
（一）驾驶机动车应当按照道路交通管理法规使用灯光、喇叭，不随意变道、穿插、超车或者超速行驶；
（二）驾驶机动车行经人行横道时，应当减速行驶；遇行人正在通过人行横道，应当停车让行；
（三）驾驶机动车遇有交叉路口阻塞时，依次停在路口以外等候，不强行进入；
（四）驾驶机动车应当向两侧主动避让执行紧急任务的警车、消防车、救护车、工程救险车和其他有紧急情况的车辆；
（五）驾驶机动车时，避免使用电话或者其他电子设备，影响交通安全；
（六）车辆应当在停车场或者准许停放的地点依次停放，不在车行道、人行道和其他妨碍交通的地点任意停放；
（七）乘坐公共交通工具，主动礼让老、弱、病、残、孕及携带婴幼儿的乘客，不抢座、占座，不在封闭车厢内违规饮食；
（八）车内人员不向车外抛掷物品；
（九）行人通过人行横道时，遵守交通信号的规定，不闯红灯，安全快速通过；
（十）其他文明出行的行为。
-/

/- 机动车行经人行横道的减速和让行规范。行经人行横道应当减速，遇行人正在通过时还应停车让行 -/
def crossingConduct (pedestrianCrossing slowed stoppedAndYielded : Bool) : Bool :=
  slowed && (!pedestrianCrossing || stoppedAndYielded)

theorem slowingAloneFailsWhenPedestrianCrosses :
    crossingConduct true true false = false := rfl

example : crossingConduct true true true = true := rfl
example : crossingConduct false true false = true := rfl
example : crossingConduct false false false = false := rfl

end LocalLaw.«辽宁省».«大连市».«大连市文明行为促进条例»


/- 《大连市文明行为促进条例》
大连市人民代表大会常务委员会 · 索引公布日 2024-10-09，施行日 2024-10-09
https://flk.npc.gov.cn/detail?id=ff808181927f127601932ad3246c5350
-/

namespace LocalLaw.«辽宁省».«大连市».«大连市文明行为促进条例».Extra23

/- 原文
第二十三条　鼓励公民无偿献血，捐献造血干细胞，依法自愿捐献遗体和人体器官（组织）。无偿献血者本人、配偶和直系亲属在血液使用方面依法享受优惠待遇。
-/

/- 无偿献血本人配偶直系亲属用血优惠。无偿献血本人配偶及直系亲属在血液使用方面依法享受优惠 -/
def dalianBloodUsePreference (unpaidDonorRelationship donor spouse directRelative bloodUse legallyEligible : Bool) : Bool :=
  unpaidDonorRelationship && (donor || spouse || directRelative) && bloodUse && legallyEligible

theorem dalianBloodUsePreferenceBoundary :
    dalianBloodUsePreference true true true true true true = true ∧ dalianBloodUsePreference true true true true true false = false := by decide

example : dalianBloodUsePreference true true true true true true = true := by decide
example : dalianBloodUsePreference true true true true true false = false := by decide

end LocalLaw.«辽宁省».«大连市».«大连市文明行为促进条例».Extra23
