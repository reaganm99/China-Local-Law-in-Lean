import Std

/- 《荆州市电动自行车管理条例》
荆州市人民代表大会常务委员会 · 索引公布日 2022-12-20，施行日 2023-03-01
https://flk.npc.gov.cn/detail?id=ff808181842c261c01857a6235f72216
-/

namespace LocalLaw.«湖北省».«荆州市».«荆州市电动自行车管理条例»

/- 原文
第十四条　电动自行车实行登记管理制度，未经公安机关交通管理部门登记上牌，不得上道路行驶。
-/

/- 未经登记上牌的道路行驶限制。登记或上牌欠缺时，电动自行车不得上道路行驶。 -/
def roadUseBarredByRegistration (registered plated : Bool) : Bool :=
  !(registered && plated)

theorem registrationAloneInsufficient :
    roadUseBarredByRegistration true false = true := rfl

example : roadUseBarredByRegistration false false = true := by decide
example : roadUseBarredByRegistration true true = false := by decide

/- 原文
第十八条　已登记的电动自行车发生登记内容变更、所有权转移或者因遗失、灭失等原因不再上道路行驶的，应当及时向公安机关交通管理部门申请办理变更登记、转移登记或者注销登记。
-/

/- 已登记车辆的三类手续。登记内容变更、所有权转移、因遗失或灭失等不再上道路分别触发对应手续。 -/
def registrationTriggers (registered detailsChanged ownershipTransferred noLongerOnRoad : Bool) :
    Bool × Bool × Bool :=
  (registered && detailsChanged, registered && ownershipTransferred, registered && noLongerOnRoad)

theorem changesAndTransferTriggers (noLongerOnRoad : Bool) :
    registrationTriggers true true true noLongerOnRoad = (true, true, noLongerOnRoad) := rfl

example : registrationTriggers true false false true = (false, false, true) := by decide
example : registrationTriggers false true true true = (false, false, false) := by decide

/- 原文
第三十一条　违反本条例第二十二条第二项、第五项、第六项、第七项规定，未佩戴安全头盔、逆向行驶、遇红灯时未在规定区域依次等候或者在未设置非机动车道的道路上行驶最高时速超过二十五公里的，由公安机关交通管理部门责令改正，处警告或者二十元罚款。
违反本条例第二十二条第四项规定，驾驶电动自行车不按照交通信号灯通行的，由公安机关交通管理部门责令改正，处警告或者五十元罚款。
-/

/- 第一款时速情形。在未设置非机动车道的道路上驾驶电动自行车，最高时速须超过二十五公里才触发该款时速事由。 -/
def speedGroundForCorrectionAndWarningOrFine (hasNonMotorLane : Bool) (topSpeed : Nat) : Bool :=
  !hasNonMotorLane && decide (25 < topSpeed)

theorem thresholdSpeedDoesNotTrigger :
    speedGroundForCorrectionAndWarningOrFine false 25 = false := rfl

example : speedGroundForCorrectionAndWarningOrFine false 26 = true := by decide
example : speedGroundForCorrectionAndWarningOrFine true 26 = false := by decide

/- 原文
第三十四条　电动自行车驾驶人违反本条例关于道路通行的规定，自愿接受交通安全学习教育、协助维护交通秩序或者参加其他社会服务的，可以依法减轻或者免除罚款处罚。
-/

/- 道路通行罚款减免的裁量条件。违反本条例道路通行规定且自愿接受交通安全学习教育、协助维护交通秩序或参加其他社会服务时，可以依法减免罚款。 -/
def discretionaryFineRelief (roadViolation voluntary education trafficHelp otherService : Bool) : Bool :=
  roadViolation && voluntary && (education || trafficHelp || otherService)

theorem otherServiceQualifies (education trafficHelp : Bool) :
    discretionaryFineRelief true true education trafficHelp true = true := by
  cases education <;> cases trafficHelp <;> decide

example : discretionaryFineRelief true true false true false = true := by decide
example : discretionaryFineRelief true false false true false = false := by decide

end LocalLaw.«湖北省».«荆州市».«荆州市电动自行车管理条例»
