import Std

/- 《黄石市电动自行车管理条例》
黄石市人民代表大会常务委员会 · 索引公布日 2021-12-16，施行日 2022-03-01
https://flk.npc.gov.cn/detail?id=ff8081817e00906b017e08f4abcc1da1
-/

namespace LocalLaw.«湖北省».«黄石市».«黄石市电动自行车管理条例»

/- 原文
第十六条　公安机关交通管理部门免费办理电动自行车登记、号牌、行驶证，所需经费由市、县（市）财政予以保障。
公安机关交通管理部门在办理电动自行车登记上牌时，应当采取发放安全驾驶宣传资料、播放视频录像等方式，对申请人进行交通安全法律法规教育和安全知识教育。
公安机关交通管理部门应当采取增设登记办理点、简化办理程序、推行带牌销售等方式，为办理电动自行车登记提供便利。
-/

/- 第一款。办理登记、号牌和行驶证均免费。 -/
def freeRegistration (registration plate permit : Nat) : Bool :=
  registration == 0 && plate == 0 && permit == 0

theorem freeRegistrationCharges : freeRegistration 0 0 0 = true := rfl

example : freeRegistration 0 0 0 = true := rfl
example : freeRegistration 0 1 0 = false := rfl

/- 原文
第十九条　电动自行车上道路行驶，应当按照规定安装号牌，并保持清晰、完整，不得故意遮挡、污损，不得转借、涂改。
公安机关交通管理部门统一监制电动自行车号牌、行驶证，并可以运用智能信息化技术制作号牌、行驶证。
-/

/- 第一款。上道路行驶时，号牌须按规定安装、清晰、完整。 -/
def roadPlateCompliant (onRoad installed legible intact : Bool) : Bool :=
  !onRoad || (installed && legible && intact)

theorem roadPlateConditionsMet (onRoad : Bool) :
    roadPlateCompliant onRoad true true true = true := by
  cases onRoad <;> rfl

example : roadPlateCompliant true true true true = true := rfl
example : roadPlateCompliant true true false true = false := rfl
example : roadPlateCompliant false false false false = true := rfl

/- 原文
第三十七条　违反本条例规定，电动自行车驾驶人自愿接受交通安全学习教育、协助维护交通秩序或者参加其他社会服务的，可以依法减轻或者免除罚款处罚。
-/

/- 罚款减免条件。违反条例的驾驶人自愿接受交通安全学习教育、协助维护交通秩序或者参加其他社会服务，可依法减免罚款。 -/
def fineReliefEligible
    (driverViolation voluntary education trafficAssistance otherService : Bool) : Bool :=
  driverViolation && voluntary && (education || trafficAssistance || otherService)

theorem voluntaryTrafficAssistanceEligible (education otherService : Bool) :
    fineReliefEligible true true education true otherService = true := by
  cases education <;> rfl

example : fineReliefEligible true true false false true = true := rfl
example : fineReliefEligible true false true true true = false := rfl

end LocalLaw.«湖北省».«黄石市».«黄石市电动自行车管理条例»
