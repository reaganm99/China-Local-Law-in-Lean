import Std

/- 《抚顺市城市环境卫生管理条例》
抚顺市人民代表大会常务委员会 · 国家库快照版本 4028abcc6127779301612867bbff2673
https://flk.npc.gov.cn/detail?id=4028abcc6127779301612867bbff2673
-/

namespace LocalLaw.«辽宁省».«抚顺市».«抚顺市城市环境卫生管理条例»

/- 原文
第十条　主次干道两侧、居住区及人流密集地区，由市城市环境卫生行政主管部门
设置封闭式垃圾容器、果皮箱等环境卫生设施。
-/

/- 所列设施设置地点与主管部门。主次干道两侧、居住区或人流密集地区任一条件成立，市城市环境卫生行政主管部门即承担该条设施设置职责 -/
def citySanitationPlacementDuty (arterialRoadside residential crowded : Bool) : Bool :=
  arterialRoadside || residential || crowded

theorem busyAreaTriggersFacilityPlacement :
    citySanitationPlacementDuty false false true = true := rfl

example : citySanitationPlacementDuty false true false = true := rfl
example : citySanitationPlacementDuty false false false = false := rfl

/- 原文
第二十二条　居住区内的旱厕由环境卫生专业单位清掏，单位自建的旱厕自行清掏或者委托环境卫生专业单位有偿清掏。
-/

/- 单位自建旱厕的清掏途径。单位自建旱厕可自行清掏，或有偿委托环境卫生专业单位清掏 -/
def unitLatrineCleaningRoute (selfCleaning professional paid : Bool) : Bool :=
  selfCleaning || (professional && paid)

theorem unitLatrinePaidProfessionalDelegation (professional paid : Bool) :
    unitLatrineCleaningRoute false professional paid = (professional && paid) := rfl

example : unitLatrineCleaningRoute true false false = true := rfl
example : unitLatrineCleaningRoute false true false = false := rfl

end LocalLaw.«辽宁省».«抚顺市».«抚顺市城市环境卫生管理条例»
