import Std

/- 《邯郸市城市公共汽车客运条例》
邯郸市人民代表大会常务委员会 · 索引公布日 2019-08-16，施行日 2019-09-01
https://flk.npc.gov.cn/detail?id=2c90e5b96c128b4c016daa6bcaa7306b
-/

namespace LocalLaw.«河北省».«邯郸市».«邯郸市城市公共汽车客运条例»

/- 原文
第二十七条　运营企业应当在运营站点配置下列服务设施和运营标识：
（一）在规定位置公布线路票价、站点名称和服务时间；
（二）在规定位置张贴投诉电话；
（三）法律、法规规定的其他服务设施和运营标识。
-/

/- 首两项固定站点公示义务。在规定位置分别公示线路票价、站点名称、服务时间并张贴投诉电话 -/
def stationPostedInfo (fare name hours complaintPhone : Bool) : Bool :=
  fare && name && hours && complaintPhone

theorem stationComplaintNumberStillRequired (complaintPhone : Bool) :
    stationPostedInfo true true true complaintPhone = complaintPhone := by
  simp [stationPostedInfo]

example : stationPostedInfo true true true true = true := by decide
example : stationPostedInfo true true true false = false := by decide
example : stationPostedInfo true true false true = false := by decide

/- 原文
第三十一条　运营车辆因出现故障或者其他原因不能继续行驶时，驾驶员和乘务员应当向乘客说明原因，组织乘客免费转乘同线路的其他运营车辆，后续运营车辆的驾驶员和乘务员不得无故拒载，并及时报告运营企业。
-/

/- 车辆无法续行时说明原因、组织转乘的义务。无法续行时，驾驶员和乘务员须说明原因并组织乘客免费转乘同线路其他运营车辆，以独立事实表示说明、组织、免费及同线路 -/
def interruptedTripResponse
    (cannotContinue explained arranged freeOfCharge sameRoute : Bool) : Bool :=
  !cannotContinue || (explained && arranged && freeOfCharge && sameRoute)

theorem freeDifferentRouteInsufficient :
    interruptedTripResponse true true true true false = false := by decide

example : interruptedTripResponse true true true true true = true := by decide
example : interruptedTripResponse true true true false true = false := by decide
example : interruptedTripResponse false false false false false = true := by decide

end LocalLaw.«河北省».«邯郸市».«邯郸市城市公共汽车客运条例»
