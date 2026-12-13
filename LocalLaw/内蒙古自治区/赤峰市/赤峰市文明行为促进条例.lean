import Std

/- 《赤峰市文明行为促进条例》
赤峰市人民代表大会常务委员会 · 索引公布日 2022-10-26，施行日 2022-11-01
https://flk.npc.gov.cn/detail?id=ff808181844230ec01853f2cc8ee2eb8
-/

namespace LocalLaw.«内蒙古自治区».«赤峰市».«赤峰市文明行为促进条例»

/- 原文
第十九条　在城市建成区饲养犬只，遵守下列行为规范：
（一）按照规定办理养犬登记，注射疫苗；
（二）携犬只出行应当拴束链绳，由具有完全民事行为能力的人牵领，有效控制，主动避让，不放任、驱使犬只恐吓、伤害他人；
（三）携犬只出行应当携带清洁用具，及时清除犬只粪便；
（四）不携犬只（导盲犬、搜救犬等工作犬除外）乘坐公共汽车等公共交通工具，携犬只乘坐客运出租汽车，须征得驾驶人同意；
（五）不虐待、遗弃犬只；
（六）其他在城市建成区饲养犬只的文明行为规范。
-/

/- 第四项携犬乘车。城市建成区养犬行为规范中，普通公共交通限工作犬例外，携犬乘坐客运出租汽车须征得驾驶人同意 -/
inductive DogRide where
  | publicBus
  | passengerTaxi

def dogRideAllowed (ride : DogRide) (workingDog driverConsent : Bool) : Bool :=
  match ride with
  | .publicBus => workingDog
  | .passengerTaxi => driverConsent

theorem workingDogTaxiNeedsConsent (driverConsent : Bool) :
    dogRideAllowed .publicBus true driverConsent = true ∧
    dogRideAllowed .passengerTaxi true driverConsent = driverConsent := by
  exact ⟨rfl, rfl⟩

example : dogRideAllowed .publicBus true false = true := by decide
example : dogRideAllowed .publicBus false true = false := by decide
example : dogRideAllowed .passengerTaxi true false = false := by decide

/- 原文
第三十八条　任何组织和个人都有权对不文明行为进行投诉举报；对不文明行为采用拍照、录音、录像等形式所做的合法记录，可以提交行政执法部门作为执法的参考。
市、旗县区精神文明建设委员会和人民政府应当建立统一的投诉举报平台和投诉举报制度，有关部门接到投诉举报应当及时调查处理，将处理结果告知投诉、举报人，并为投诉、举报人保密。
-/

/- 第二款有关部门收到投诉举报后的义务。有关部门接到投诉举报后，须及时调查处理、告知举报人处理结果并为其保密 -/
def reportHandlingMet (received timelyHandling informed confidential : Bool) : Bool :=
  !received || (timelyHandling && informed && confidential)

theorem reportHandlingRequiresConfidentiality (confidential : Bool) :
    reportHandlingMet true true true confidential = confidential := rfl

example : reportHandlingMet true true true true = true := by decide
example : reportHandlingMet true true true false = false := by decide
example : reportHandlingMet true true false true = false := by decide

end LocalLaw.«内蒙古自治区».«赤峰市».«赤峰市文明行为促进条例»
