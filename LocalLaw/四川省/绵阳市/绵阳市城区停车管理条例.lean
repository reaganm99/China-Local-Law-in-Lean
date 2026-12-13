import Std

/- 《绵阳市城区停车管理条例》
绵阳市人民代表大会常务委员会 · 索引公布日 2023-05-31，施行日 2023-07-01
https://flk.npc.gov.cn/detail?id=ff80818188d322d501890b8ce6a15e93
-/

namespace LocalLaw.«四川省».«绵阳市».«绵阳市城区停车管理条例»

/- 原文
第二条　绵阳市行政区域内城市建成区停车设施的规划、建设、管理和停车行为的规范等，适用本条例。
公共交通、道路客运、道路货运、危险物品运输、工程运输等车辆的停车设施规划、建设和管理，按照国家、省、市有关规定执行。
-/

/- 适用范围。城市建成区内一般停车事项适用本条例，所列专业运输车辆设施依有关规定执行 -/
def parkingOrdinanceApplies (builtUp parkingMatter specialVehicleFacility : Bool) : Bool :=
  builtUp && parkingMatter && !specialVehicleFacility

theorem specialTransportFacilityExcluded (a b : Bool) :
    parkingOrdinanceApplies a b true = false := by
  cases a <;> cases b <;> decide

example : parkingOrdinanceApplies true true false = true := by decide
example : parkingOrdinanceApplies false true false = false := by decide

/- 原文
第六条　市人民政府统筹推进停车管理和服务的智能化、信息化工作，提升停车管理和服务的科技化水平。
-/

/- 市政府统筹。停车管理和服务的智能化、信息化均纳入市政府统筹 -/
def parkingTechnologyCoordination (managementSmart managementDigital
    serviceSmart serviceDigital : Bool) : Bool :=
  managementSmart && managementDigital && serviceSmart && serviceDigital

theorem managementAloneInsufficient :
    parkingTechnologyCoordination true true false false = false := by decide

example : parkingTechnologyCoordination true true true true = true := by decide
example : parkingTechnologyCoordination true true true false = false := by decide

/- 原文
第十四条　在停车泊位供需矛盾突出的区域，城市管理主管部门在征求公安机关交通管理、住房和城乡建设、消防救援等主管部门意见后，可以利用城市公共场地设置临时停车场（泊位）。
经住宅小区业主依法共同决定，利用城市道路规划红线外与建筑物外缘之间的业主共有的开放式场地设置临时停车场（泊位）的，或者土地使用权人利用待建土地、空闲场地等设置临时停车场（泊位）的，应当在设置前向城市管理主管部门书面报告。对符合规划要求的，城市管理主管部门应当在收到报告十日内，会同自然资源和规划、公安机关交通管理、住房和城乡建设、消防救援等主管部门进行现场查勘，并给予指导。
临时停车场（泊位）的设置，应当保障行人、非机动车的通行和安全，不得占用城市道路人行道及规划绿地，不得借用城市道路人行道设置出入口，不得妨碍消防设施和市政基础设施的正常使用。
临时停车场（泊位）设置的程序、标准和监督管理等具体办法由市、县（市）人民政府制定。
-/

/- 临时停车场报告后办理。符合规划的书面报告触发十日内联合现场查勘和指导 -/
def temporaryParkingResponse (reportReceived planningConforms jointVisit guidance : Bool)
    (daysSinceReceipt : Nat) : Bool :=
  reportReceived && planningConforms && jointVisit && guidance && decide (daysSinceReceipt ≤ 10)

theorem inspectionDeadlineBoundary :
    temporaryParkingResponse true true true true 10 = true ∧
    temporaryParkingResponse true true true true 11 = false := by decide

example : temporaryParkingResponse true true true true 3 = true := by decide
example : temporaryParkingResponse true true false true 3 = false := by decide

/- 原文
第十九条　下列区域不得设置道路临时停车泊位：
（一）消防通道、大型公共建筑附近的疏散通道；
（二）燃气管道、光缆线路等地下管线密集区域；
（三）已建成能够提供充足车位的公共停车场所服务半径三百米内的区域；
（四）道路交叉口和学校出入口、公共交通站点附近三十米范围内的区域；
（五）其他不得设置的区域。
-/

/- 道路临时泊位选址距离。已能提供充足车位的公共停车场服务半径三百米内不得设置道路临时泊位 -/
def barredByPublicParkingSupply (sufficientExistingSupply : Bool) (distanceMeters : Nat) : Bool :=
  sufficientExistingSupply && decide (distanceMeters ≤ 300)

theorem publicParkingRadiusBoundary :
    barredByPublicParkingSupply true 300 = true ∧
    barredByPublicParkingSupply true 301 = false := by decide

example : barredByPublicParkingSupply true 100 = true := by decide
example : barredByPublicParkingSupply false 100 = false := by decide

end LocalLaw.«四川省».«绵阳市».«绵阳市城区停车管理条例»
