import Std

/- 《四平市机动车停车条例》
四平市人民代表大会常务委员会 · 索引公布日 2020-06-23，施行日 2020-08-01
https://flk.npc.gov.cn/detail?id=ff808081736bb19d017452809cf0105d
-/

namespace LocalLaw.«吉林省».«四平市».«四平市机动车停车条例»

/- 原文
第七条　建设单位应当按照国家有关规定及相关工程建设标准建设公共停车场和专用停车场；配套建设的停车场，应当与主体工程同步设计，同步施工，同时验收，同时交付使用。
自然资源部门应当在作出建设项目规划审批前，征求公安机关交通管理部门对公共停车场和专用停车场设计方案的意见，并会同住建、公安机关交通管理部门对公共停车场进行交通影响评价。
-/

/- 第一款配套停车场。配套停车场与主体工程在设计、施工、验收和交付四个阶段同步。 -/
def parkingSynchronized (design construction acceptance handover : Bool) : Bool :=
  design && construction && acceptance && handover

theorem handoverCompletesSynchronization (handover : Bool) :
    parkingSynchronized true true true handover = handover := by
  rfl

example : parkingSynchronized true true true true = true := by decide
example : parkingSynchronized true true true false = false := by decide

/- 原文
第二十六条　违反本条例第十七条第一款规定，在城市道路停车泊位内未按照规定停车的，由公安机关交通管理部门依照《中华人民共和国道路交通安全法》有关规定处罚。
违反第二款规定，在城市道路停车泊位以外的人行道上停车的，由公安机关交通管理部门处二百元罚款。
-/

/- 第二款人行道停车。城市道路停车泊位以外的人行道违法停车适用二百元罚款。 -/
def sidewalkParkingFine (parked onSidewalk inCityRoadBay : Bool) : Option Nat :=
  if parked && onSidewalk && !inCityRoadBay then some 200 else none

theorem outsideBaySidewalkFine (inCityRoadBay : Bool) :
    sidewalkParkingFine true true inCityRoadBay =
      (if inCityRoadBay then none else some 200) := by
  cases inCityRoadBay <;> rfl

example : sidewalkParkingFine true true false = some 200 := by decide
example : sidewalkParkingFine true true true = none := by decide

/- 原文
第二十九条　违反本条例第二十条规定，在城市道路或者其他公共场所停放废弃机动车的，由公安机关交通管理部门或者城市管理行政执法部门将废弃机动车拖移至不妨碍交通的地点或者本部门指定的地点。
-/

/- 拖移地点及适用场所。在城市道路或其他公共场所停放废弃机动车而违反第二十条时，拖移目的地须不妨碍交通或由本部门指定。 -/
def validAbandonedVehicleTow (violatesArticle20 onCityRoad inOtherPublicPlace
    clearsTraffic departmentDesignated : Bool) : Bool :=
  violatesArticle20 && (onCityRoad || inOtherPublicPlace) &&
    (clearsTraffic || departmentDesignated)

theorem eitherTowDestinationSuffices
    (onCityRoad inOtherPublicPlace clearsTraffic departmentDesignated : Bool)
    (place : (onCityRoad || inOtherPublicPlace) = true) :
    validAbandonedVehicleTow true onCityRoad inOtherPublicPlace clearsTraffic
      departmentDesignated = (clearsTraffic || departmentDesignated) := by
  unfold validAbandonedVehicleTow
  rw [place]
  rfl

example : validAbandonedVehicleTow true false true false true = true := by decide
example : validAbandonedVehicleTow true true false false false = false := by decide

end LocalLaw.«吉林省».«四平市».«四平市机动车停车条例»
