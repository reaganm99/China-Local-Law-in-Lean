import Std

/- 《日照市公园条例》
日照市人民代表大会常务委员会 · 索引公布日 2021-01-28，施行日 2021-05-01
https://flk.npc.gov.cn/detail?id=ff80808177e757ac0177ec980cae0718
-/

namespace LocalLaw.«山东省».«日照市».«日照市公园条例»

/- 原文
第三十七条　除以下车辆外，其他车辆未经公园管理单位允许，不得进入公园：
（一）老、幼、病、残者专用的非机动车；
（二）公园专用观光车辆；
（三）公园内施工、养护等作业车辆；
（四）执行任务的公安、消防、救护、抢险、综合执法等公务车辆。
设有自行车道的公园，应当允许未安装动力驱动装置的自行车进入。
进入公园的车辆，应当按照公园管理单位规定的速度和路线行驶，并在指定的地点停放。
-/

/- 第一、二款的车辆入园规则。通常须取得管理单位允许，法定豁免车辆和设自行车道公园的无动力自行车分别适用例外 -/
inductive ParkVehicle
  | dedicatedNonMotorized | parkSightseeing | parkWork
  | publicDutyInProgress | unpoweredBicycle | other

def vehicleMayEnter (authorized cycleway : Bool) (vehicle : ParkVehicle) : Bool :=
  authorized || (match vehicle with
    | .dedicatedNonMotorized | .parkSightseeing | .parkWork | .publicDutyInProgress => true
    | .unpoweredBicycle => cycleway
    | .other => false)

theorem unpoweredBicycleOnParkCycleway :
    vehicleMayEnter false true .unpoweredBicycle = true := by decide

example : vehicleMayEnter false false .parkWork = true := by decide
example : vehicleMayEnter false false .unpoweredBicycle = false := by decide
example : vehicleMayEnter false true .other = false := by decide

/- 原文
第三十八条　公园管理单位可以将公园全部或者部分划为禁止遛犬区，禁止携带犬只进入，残疾人需要携带导盲犬、扶助犬的除外。 
禁止携带犬只进入的公园，应当在公园入口处等显著位置设置禁止标志。未禁止的，犬只携带者应当遵守公园管理规定，由成年人使用束犬链（绳）牵领，备好处置袋并及时清除犬粪。
-/

/- 第一款禁遛犬区及第二款未禁区牵领规则。禁区对残疾人因需要携带导盲犬或扶助犬设例外，未禁止时要求成年牵领、束犬链绳及犬粪处置 -/
def parkDogEntry (banZone disabled needsDog guideOrAssistanceDog : Bool) : Bool :=
  !banZone || (disabled && needsDog && guideOrAssistanceDog)

def openZoneDogHandling (adult leash disposalBag promptCleanup : Bool) : Bool :=
  adult && leash && disposalBag && promptCleanup

theorem dogBanRequiresAssistanceException
    (disabled needsDog guideOrAssistanceDog : Bool) :
    parkDogEntry true disabled needsDog guideOrAssistanceDog = true ↔
      disabled = true ∧ needsDog = true ∧ guideOrAssistanceDog = true := by
  cases disabled <;> cases needsDog <;> cases guideOrAssistanceDog <;> decide

example : parkDogEntry true true true true = true := by decide
example : parkDogEntry true true false true = false := by decide
example : openZoneDogHandling true true false true = false := by decide

end LocalLaw.«山东省».«日照市».«日照市公园条例»
