import Std

/- 《抚顺市机动车停车条例》
抚顺市人民代表大会常务委员会 · 索引公布日 2022-06-16，施行日 2022-10-01
https://flk.npc.gov.cn/detail?id=ff80818181d823c501821af13d7708ca
-/

namespace LocalLaw.«辽宁省».«抚顺市».«抚顺市机动车停车条例»

/- 原文
第二十五条　单位和个人应当遵从设置停车场（位）设施建设规划要求，不得将停车设施挪作他用，不得改变公共停车场为社会车辆提供停放服务的用途。
-/

/- 停车设施用途。同时核对规划、一般停车设施用途和公共停车场服务用途。 -/
def ParkingUseCompliant (followsPlan diverted publicLot changesPublicService : Bool) : Bool :=
  followsPlan && !diverted && !(publicLot && changesPublicService)

theorem public_service_conversion_fails (plan diverted : Bool) :
    ParkingUseCompliant plan diverted true true = false := by
  cases plan <;> cases diverted <;> decide

example : ParkingUseCompliant true false true false = true := by decide
example : ParkingUseCompliant true false true true = false := by decide

/- 原文
第二十八条　居民住宅区、学校周边停车设施无法满足停车需求的，市、县住房和城乡建设主管部门可以会同公安机关交通管理部门，在居民住宅区、学校周边街路设置临时停车区域、泊位，明示临时停放时段。
-/

/- 住宅区或学校周边临时停车。以周边停车供给不足为前提，核对市县住建主管部门是否会同交管部门设置并明示时段。 -/
def TemporaryParkingCompliant
    (nearHousing nearSchool insufficient housingAuthority trafficJoint hoursPosted : Bool) : Bool :=
  (nearHousing || nearSchool) && insufficient && housingAuthority && trafficJoint && hoursPosted

theorem unannounced_hours_fail (housing school shortage authority joint : Bool) :
    TemporaryParkingCompliant housing school shortage authority joint false = false := by
  simp [TemporaryParkingCompliant]

example : TemporaryParkingCompliant false true true true true true = true := by decide
example : TemporaryParkingCompliant true false false true true true = false := by decide

end LocalLaw.«辽宁省».«抚顺市».«抚顺市机动车停车条例»
