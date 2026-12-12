import Std

/- 《舟山市居家养老服务促进条例》
舟山市人民代表大会常务委员会 · 索引公布日 2021-08-25，施行日 2022-01-01
https://flk.npc.gov.cn/detail?id=ff8081817b9fa115017bbe0b42be7f0c
-/

namespace LocalLaw.«浙江省».«舟山市».«舟山市居家养老服务促进条例»

/- 原文
第十二条　市、县(区)人民政府应当以乡(镇)、街道为单位,根据老年人口数量、居家养老服务需求、服务半径和海岛实际,至少集中配置一处区域性居家养老服务设施,其新建单处居家养老服务用房套内建筑面积不得少于五百平方米。
各行政村根据居家老年人实际需求配置居家养老服务设施。
-/

/- 按乡镇街道配置区域性设施。检查区域性设施数量下限和新建单处服务用房套内建筑面积下限 -/
def article12FacilityMinimum (facilityCount : Nat) (newRoomAreas : List Nat) : Bool :=
  decide (1 ≤ facilityCount) && newRoomAreas.all (fun area => decide (500 ≤ area))

theorem existingFacilitySatisfiesCount : article12FacilityMinimum 1 [] = true := by decide

example : article12FacilityMinimum 2 [500, 600] = true := by decide
example : article12FacilityMinimum 2 [499, 600] = false := by decide
example : article12FacilityMinimum 0 [] = false := by decide

/- 原文
第十四条　居家养老服务用房应当符合居家养老服务设施相关规范,优先设置在地上底层,设有独立出入口。二层以上的居家养老服务用房应当设置电梯或者无障碍坡道。
多个住宅小区统筹配置的居家养老服务用房宜设置在临街(路)区域。
-/

/- 用房出入口和楼层无障碍要求。检查独立出入口，二层及以上进一步检查电梯或无障碍坡道 -/
def article14Access (floor : Nat) (separateEntrance elevator ramp : Bool) : Bool :=
  separateEntrance && (decide (floor < 2) || elevator || ramp)

theorem rampSatisfiesSecondFloor : article14Access 2 true false true = true := by decide

example : article14Access 1 true false false = true := by decide
example : article14Access 2 true false false = false := by decide
example : article14Access 3 false true true = false := by decide

end LocalLaw.«浙江省».«舟山市».«舟山市居家养老服务促进条例»
