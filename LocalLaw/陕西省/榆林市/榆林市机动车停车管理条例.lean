import Std

/- 《榆林市机动车停车管理条例》
榆林市人民代表大会常务委员会 · 索引公布日 2023-05-04，施行日 2023-06-01
https://flk.npc.gov.cn/detail?id=ff8081818a1cb709018a2bcbc97a4e2e
-/

namespace LocalLaw.«陕西省».«榆林市».«榆林市机动车停车管理条例»

/- 原文
第一条　为了加强机动车停车治理，合理引导停车需求，规范停车秩序，促进城市交通可持续发展，根据《中华人民共和国道路交通安全法》《陕西省实施<中华人民共和国道路交通安全法>办法》等有关法律、法规，结合本市实际，制定本条例。
-/

/- 立法目的中的停车需求及秩序。合理引导停车需求并规范停车秩序是条例所列目的。 -/
def parkingPurposeRule (guidesDemand regulatesOrder : Bool) : Bool :=
  guidesDemand && regulatesOrder
theorem parkingPurpose : parkingPurposeRule true true = true := rfl
example : parkingPurposeRule true true = true := by decide
example : parkingPurposeRule true false = false := by decide

/- 原文
第二条　市、县（市、区）人民政府所在地城市建成区机动车停车场规划、建设、使用以及停车管理、服务适用本条例。
公共交通、道路客货运输车辆和危险化学品运输车辆等专用停车场的规划、建设、管理，适用国家和本省、市其他有关规定。
-/

/- 普通停车的地域和事项适用范围。市县政府所在地城市建成区内的普通机动车停车事项纳入本条例。 -/
def parkingCoverageRule (builtUp seat ordinary : Bool) : Bool :=
  builtUp && seat && ordinary
theorem parkingCoverage : parkingCoverageRule true true false = false := rfl
example : parkingCoverageRule true true true = true := by decide
example : parkingCoverageRule true true false = false := by decide

/- 原文
第十五条　既有住宅小区配建的停车场不能满足业主停车需求的，在不影响消防安全、道路通行等情况下，经业主依法共同决定，可以统筹利用业主共有道路、场地划定业主共有的停车泊位。
-/

/- 小区规划共有泊位的条件。停车需求未满足且道路通行、消防安全等条件无不利影响时，还须业主依法共同决定。 -/
def sharedParkingRule (shortage noAdverseImpact jointDecision : Bool) : Bool :=
  shortage && noAdverseImpact && jointDecision
theorem sharedParking : sharedParkingRule true true false = false := rfl
example : sharedParkingRule true true true = true := by decide
example : sharedParkingRule true false true = false := by decide

/- 原文
第二十条　任何单位和个人不得擅自在道路停车泊位上设置地桩、地锁等障碍，或者以其他方式阻碍、影响道路停车泊位的使用，但因市政公用设施日常维护或者大修改造等需要影响泊位使用的除外。
-/

/- 擅自影响道路停车泊位使用。因市政设施维护或改造等需要影响使用的，适用例外。 -/
def roadParkingObstructionRule (unauthorized interference maintenanceException : Bool) : Bool :=
  unauthorized && interference && !maintenanceException
theorem roadParkingObstruction : roadParkingObstructionRule true true true = false := rfl
example : roadParkingObstructionRule true true false = true := by decide
example : roadParkingObstructionRule true true true = false := by decide

end LocalLaw.«陕西省».«榆林市».«榆林市机动车停车管理条例»
