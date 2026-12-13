import Std

/- 《巴彦淖尔市城市客运交通管理条例》
巴彦淖尔市人民代表大会常务委员会 · 索引公布日 2025-12-08，施行日 2026-01-01
https://flk.npc.gov.cn/detail?id=ff8081819aedd494019b4958bba012be
-/

namespace LocalLaw.«内蒙古自治区».«巴彦淖尔市».«巴彦淖尔市城市客运交通管理条例»

/- 原文
第二十一条　巡游出租汽车经营权实行无偿配置、有期限使用，使用期限为八年。
-/

/- 巡游出租汽车经营权配置方式及期限。配置应当无偿，使用期限为八年 -/
def cruisingTaxiAllocationFits (fee wholeYears : Nat) : Prop :=
  fee = 0 ∧ wholeYears = 8
theorem chargedAllocationFails (fee wholeYears : Nat) (charged : 0 < fee) :
    ¬ cruisingTaxiAllocationFits fee wholeYears := by
  intro fits
  exact (Nat.ne_of_gt charged) fits.1
example : cruisingTaxiAllocationFits 0 8 := by unfold cruisingTaxiAllocationFits; decide
example : ¬ cruisingTaxiAllocationFits 0 9 := by unfold cruisingTaxiAllocationFits; decide

/- 原文
第三十二条　网约出租汽车经营者除第三十一条规定外，应当同时遵守下列规定：
（一）对车辆运行和服务过程进行实时动态监控，保证线上提供的驾驶员、车辆与线下实际提供服务的驾驶员、车辆一致；
（二）建立对运营车辆、驾驶员的审查制度，不得向未取得经营许可的车辆或者驾驶员提供网约出租汽车运营服务信息对接；
（三）如实记录车辆、驾驶员服务信息，并将相关信息及运营数据实时准确完整传输至网络预约出租汽车监管信息交互平台；
（四）车辆不得喷涂、张贴、安装巡游出租汽车运营标志；
（五）对经营过程中采集的驾驶员、约车人和乘客信息严格保密、不得篡改，除法律、法规规定外，不得向第三方提供；
（六）依法配合相关部门开展调取查阅数据信息等工作；
（七）法律、法规的其他规定。
-/

/- 第二项信息对接经营许可限制。提供运营服务信息对接时，车辆和驾驶员均须取得经营许可 -/
def informationConnectionFits (connected vehicleLicensed driverLicensed : Bool) : Bool :=
  !connected || (vehicleLicensed && driverLicensed)
theorem driverPermitRequiredForConnectedService (vehicleLicensed driverLicensed : Bool)
    (fits : informationConnectionFits true vehicleLicensed driverLicensed = true) :
    driverLicensed = true := by
  cases vehicleLicensed <;> cases driverLicensed <;> simp_all [informationConnectionFits]
example : informationConnectionFits true true true = true := by decide
example : informationConnectionFits true true false = false := by decide

end LocalLaw.«内蒙古自治区».«巴彦淖尔市».«巴彦淖尔市城市客运交通管理条例»
