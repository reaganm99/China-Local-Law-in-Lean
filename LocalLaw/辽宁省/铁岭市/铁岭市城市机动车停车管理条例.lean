import Std

/- 《铁岭市城市机动车停车管理条例》
铁岭市人民代表大会常务委员会 · 索引公布日 2025-04-03，施行日 2025-05-01
https://flk.npc.gov.cn/detail?id=ff808181968021090196b3d3fe702973
-/

namespace LocalLaw.«辽宁省».«铁岭市».«铁岭市城市机动车停车管理条例»

/- 原文
第十二条　待建土地、空闲厂区、边角空地等闲置场所，经土地使用权人同意，可以设置临时公共停车场。
设置临时公共停车场，由市、县（市、区）人民政府组织，住房城乡建设部门负责，会同公安机关交通管理、城市管理、自然资源、发展改革、交通运输、应急管理、消防救援等部门或者单位，通过联席会议等工作协调机制进行审定。
-/

/- 在闲置场所设置临时公共停车场。闲置场所须有土地使用权人同意，政府组织、住建部门负责并会同有关部门或单位通过协调机制审定 -/
def temporaryLotConditions (idleSite landUseHolderConsent governmentOrganized
    housingDepartmentLed coordinatedApproval : Bool) : Bool :=
  idleSite && landUseHolderConsent && governmentOrganized && housingDepartmentLed && coordinatedApproval

theorem temporaryLotRequiresConsent (idleSite governmentOrganized housingDepartmentLed coordinatedApproval : Bool) :
    temporaryLotConditions idleSite false governmentOrganized housingDepartmentLed coordinatedApproval = false := by
  simp [temporaryLotConditions]

example : temporaryLotConditions true true true true true = true := by decide
example : temporaryLotConditions true true true true false = false := by decide

/- 原文
第二十七条　机动车驾驶人驾驶机动车在非禁止停车的道路路边临时停车时，应当紧靠道路右侧，不得妨碍其他车辆、行人通行，且机动车驾驶人不得离车，上下人员或者装卸物品后，立即驶离。
-/

/- 非禁停道路的路边临时停车。紧靠道路右侧，不妨碍其他车辆或行人通行，驾驶人留在车内，在上下人或装卸完毕后立即驶离 -/
def temporaryStopComplies (atRightEdge obstructsVehicles obstructsPedestrians
    driverRemains operationFinished promptlyDeparts : Bool) : Bool :=
  atRightEdge && !obstructsVehicles && !obstructsPedestrians && driverRemains &&
    (!operationFinished || promptlyDeparts)

theorem temporaryStopMustNotObstructPedestrians :
    temporaryStopComplies true false true true true true = false := by decide

example : temporaryStopComplies true false false true true true = true := by decide
example : temporaryStopComplies true false false true true false = false := by decide
example : temporaryStopComplies true false false true false false = true := by decide

/- 原文
第二十九条　违反本条例第二十六条第一项至第四项和第二十七条关于机动车在公共停车泊位、道路停车泊位停车和临时停车规定的，公安机关交通管理部门可以指出违法行为，并予以口头警告，令其立即驶离。
机动车驾驶人不在现场或者虽在现场但拒绝立即驶离，妨碍其他车辆、行人通行的，由公安机关交通管理部门处一百元罚款，并可以依法将该机动车拖移至不妨碍交通的地点或者公安机关交通管理部门指定的地点停放。公安机关交通管理部门拖车不得向当事人收取费用，并应当及时告知当事人停放地点。
-/

/- 指定停车违法行为的一百元罚款。以违反第二十六条第一至四项或第二十七条为前提，驾驶人不在现场或拒绝立即驶离，并且妨碍车辆或行人通行时，处一百元罚款 -/
def parkingFine (coveredViolation driverPresent refusesImmediateDeparture obstructsPassage : Bool) : Option Nat :=
  if coveredViolation && (!driverPresent || refusesImmediateDeparture) && obstructsPassage
  then some 100
  else none

theorem refusalWithObstructionTriggersFine : parkingFine true true true true = some 100 := by decide

example : parkingFine true false false true = some 100 := by decide
example : parkingFine true false false false = none := by decide
example : parkingFine true true false true = none := by decide

end LocalLaw.«辽宁省».«铁岭市».«铁岭市城市机动车停车管理条例»
