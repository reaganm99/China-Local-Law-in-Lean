import Std

/- 《汉中市机动车停车场管理条例》
汉中市人民代表大会常务委员会 · 索引公布日 2023-12-29，施行日 2024-03-01
https://flk.npc.gov.cn/detail?id=ff8081818d6d9371018d7333eeb212bf
-/

namespace LocalLaw.«陕西省».«汉中市».«汉中市机动车停车场管理条例»

/- 原文
第二条　本市行政区域内停车场的规划、建设、使用，以及停车管理、停车服务适用本条例。
公共交通、道路客货运输车辆、危险化学品运输车辆等停车场的规划、建设、管理，适用国家和本省、市其他有关规定。
-/

/- 普通停车场适用范围。本市行政区域内普通停车场的规划、建设、使用及停车管理、服务适用本条例，专用类别按相关规定处理。 -/
def ordinaryParkingScope (inCity listedActivity specialCategory : Bool) : Bool :=
  inCity && listedActivity && !specialCategory

theorem localOrdinaryParkingInScope : ordinaryParkingScope true true false = true := by decide

example : ordinaryParkingScope true true false = true := localOrdinaryParkingInScope
example : ordinaryParkingScope true true true = false := by decide

/- 原文
第九条　加强文明停车宣传教育，倡导规范停车，鼓励开展维护停车秩序等志愿活动。
-/

/- 文明停车志愿活动。鼓励开展维护停车秩序等志愿活动。 -/
def encouragedParkingActivity (voluntary maintainsOrder : Bool) : Bool :=
  voluntary && maintainsOrder

theorem voluntaryOrderMaintenanceEncouraged : encouragedParkingActivity true true = true := by decide

example : encouragedParkingActivity true true = true := voluntaryOrderMaintenanceEncouraged
example : encouragedParkingActivity false true = false := by decide

/- 原文
第十七条　城市道路规划红线外与建筑物外缘之间的开放式场地可以按照相关规定设置停车场，属于城市公共空间的，由城市管理部门会同公安机关交通管理、自然资源、消防救援等部门统一施划管理。
-/

/- 城市公共空间停车场施划。位于城市道路规划红线外与建筑物外缘之间的开放式场地，属于城市公共空间时由城市管理部门会同有关部门统一施划管理。 -/
def jointParkingDelineation (betweenBoundaries openSite publicSpace : Bool) : Bool :=
  betweenBoundaries && openSite && publicSpace

theorem publicOpenSiteJointlyDelineated : jointParkingDelineation true true true = true := by decide

example : jointParkingDelineation true true true = true := publicOpenSiteJointlyDelineated
example : jointParkingDelineation true true false = false := by decide

/- 原文
第四十一条　违反本条例第三十一条、第三十三条关于机动车停放、临时停车规定的，公安机关交通管理部门可以指出违法行为，并予以口头警告，令其立即驶离。
驾驶人不在现场或者虽在现场但拒绝立即驶离，妨碍其他车辆、行人通行的，由公安机关交通管理部门按照有关法律、法规进行处罚。
-/

/- 妨碍通行时处罚。违反指定停放规定，驾驶人不在现场或拒绝立即驶离，并妨碍通行的，由公安机关交通管理部门依法处罚。 -/
def parkingPenaltyConditions (violation present refusesDeparture obstructsPassage : Bool) : Bool :=
  violation && (!present || refusesDeparture) && obstructsPassage

theorem absentDriverObstructionMeetsConditions : parkingPenaltyConditions true false false true = true := by decide

example : parkingPenaltyConditions true false false true = true := absentDriverObstructionMeetsConditions
example : parkingPenaltyConditions true false false false = false := by decide

end LocalLaw.«陕西省».«汉中市».«汉中市机动车停车场管理条例»
