import Std

/- 《杭州市道路交通安全管理条例》
杭州市人民代表大会常务委员会 · 索引公布日 2026-04-01，施行日 2026-04-01
https://flk.npc.gov.cn/detail?id=ff8081819dba0be4019dcdc4f38d332a
-/

namespace LocalLaw.«浙江省».«杭州市».«杭州市道路交通安全管理条例»

/- 原文
第八条　市人民政府可以根据城市发展规模、大气环境质量状况和道路交通状况，对一定区域的机动车实行总量调控。实行总量调控前，应当以听证会等适当方式广泛征求公众意见。
除国家机关用于执行公务的以外，在本市上城区、拱墅区、西湖区、滨江区行政区域和钱塘区下沙街道、白杨街道辖区内，摩托车不予登记。
-/

/- 指定区域内摩托车登记。对本条列明辖区中的摩托车不予登记，国家机关用于执行公务的车辆适用例外 -/
def motorcycleRegistrationRestricted (listedArea motorcycle stateAgency officialUse : Bool) : Bool :=
  listedArea && motorcycle && !(stateAgency && officialUse)

theorem officialUseExemptsRegistrationRestriction (area motorcycle : Bool) :
    motorcycleRegistrationRestricted area motorcycle true true = false := by
  simp [motorcycleRegistrationRestricted]

example : motorcycleRegistrationRestricted true true false true = true := by decide
example : motorcycleRegistrationRestricted true true true true = false := by decide

/- 原文
第十八条　公安机关交通管理部门依法不予登记的车辆或者机具不得上道路行驶，法律、法规规定不需登记的除外。
-/

/- 不予登记车辆或者机具的上路限制。依法不予登记的车辆或者机具不得上道路行驶，法定无需登记情形除外 -/
def roadUseProhibited (registrationLawfullyDenied exemptFromRegistration : Bool) : Bool :=
  registrationLawfullyDenied && !exemptFromRegistration

theorem registrationExemptionRemovesRoadProhibition (denied : Bool) :
    roadUseProhibited denied true = false := by
  simp [roadUseProhibited]

example : roadUseProhibited true false = true := by decide
example : roadUseProhibited true true = false := by decide

end LocalLaw.«浙江省».«杭州市».«杭州市道路交通安全管理条例»


/- 《杭州市道路交通安全管理条例》
杭州市人民代表大会常务委员会 · 索引公布日 2026-04-01，施行日 2026-04-01
https://flk.npc.gov.cn/detail?id=ff8081819dba0be4019dcdc4f38d332a
-/

namespace LocalLaw.«浙江省».«杭州市».«杭州市道路交通安全管理条例».Extra15

/- 原文
第十五条　在摩托车、电动自行车、残疾人机动轮椅车等机动车、非机动车的销售场所，销售者应当在显著位置张贴有关机动车、非机动车不予登记或者禁止通行的告示。
-/

/- 车辆销售者显著告示义务。销售者在所列车辆销售场所显著张贴不予登记或禁止通行的告示 -/
def vehicleSalesRegistrationNotice (vehicleSeller coveredVehicleSalesSite prominentNotice registrationUnavailable travelProhibited : Bool) : Bool :=
  vehicleSeller && coveredVehicleSalesSite && prominentNotice && (registrationUnavailable || travelProhibited)

theorem vehicleSalesRegistrationNoticeBoundary :
    vehicleSalesRegistrationNotice true true true true true = true ∧ vehicleSalesRegistrationNotice true true false true true = false := by decide

example : vehicleSalesRegistrationNotice true true true true true = true := by decide
example : vehicleSalesRegistrationNotice true true false true true = false := by decide

end LocalLaw.«浙江省».«杭州市».«杭州市道路交通安全管理条例».Extra15
