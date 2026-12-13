import Std

/- 《扬州市住宅电梯安全管理条例》
扬州市人民代表大会常务委员会 · 索引公布日 2024-01-24，施行日 2024-05-01
https://flk.npc.gov.cn/detail?id=ff8081818d736ac1018dc557517c362c
-/

namespace LocalLaw.«江苏省».«扬州市».«扬州市住宅电梯安全管理条例»

/- 原文
第二条　本市行政区域内住宅电梯的选型配置、制造安装、使用管理、维护保养、检验、检测、应急处置与监督管理等活动，适用本条例。
本条例所称住宅电梯（以下简称电梯），是指住宅楼（含商住楼内的住宅）安装使用的公用电梯。
单一家庭自用电梯的安全管理不适用本条例，但是改作公共使用的，按照本条例执行。
-/

/- 住宅电梯适用范围。以本市行政区域内的相关活动为前提，纳入住宅楼公用电梯及已改作公共使用的单一家庭自用电梯。 -/
inductive ResidentialElevatorKind where
  | sharedInResidentialBuilding
  | singleHousehold (convertedToShared : Bool)
  | other

def regulationApplies (withinCity coveredActivity : Bool)
    (kind : ResidentialElevatorKind) : Bool :=
  withinCity && coveredActivity &&
    (match kind with
     | .sharedInResidentialBuilding => true
     | .singleHousehold converted => converted
     | .other => false)

theorem converted_home_elevator_coverage (withinCity coveredActivity converted : Bool) :
    regulationApplies withinCity coveredActivity (.singleHousehold converted) = true ↔
      withinCity = true ∧ coveredActivity = true ∧ converted = true := by
  cases withinCity <;> cases coveredActivity <;> cases converted <;> decide

example : regulationApplies true true (.singleHousehold true) = true := by decide
example : regulationApplies true true (.singleHousehold false) = false := by decide

/- 原文
第十四条　电梯的安装、改造、修理，应当由电梯制造单位或者其委托的依法取得相应许可的单位进行。原电梯制造单位已经注销或者不再具有相应资质的，由依法取得相应许可的单位进行改造、修理。
依照前款规定接受委托的单位，不得转委托或者变相转委托安装、改造、修理业务。
-/

/- 安装、改造、修理单位资格。将原制造单位注销或不再具备相应资质时的相应许可例外限于改造、修理，并排除受托单位转委托或变相转委托。 -/
inductive ElevatorWork where
  | installation
  | modification
  | repair
  deriving DecidableEq

def authorizedElevatorWork (work : ElevatorWork)
    (manufacturerPerforming commissioned licensed manufacturerUnavailable
      redelegated : Bool) : Bool :=
  !redelegated &&
    (manufacturerPerforming || (licensed &&
      (commissioned || (manufacturerUnavailable && decide (work ≠ .installation)))))

theorem manufacturer_exception_excludes_installation :
    authorizedElevatorWork .installation false false true true false = false ∧
    authorizedElevatorWork .modification false false true true false = true ∧
    authorizedElevatorWork .repair false false true true false = true := by
  decide

example : authorizedElevatorWork .installation false true true false false = true := by decide
example : authorizedElevatorWork .installation false true true false true = false := by decide

end LocalLaw.«江苏省».«扬州市».«扬州市住宅电梯安全管理条例»


/- 《扬州市住宅电梯安全管理条例》
扬州市人民代表大会常务委员会 · 索引公布日 2024-01-24，施行日 2024-05-01
https://flk.npc.gov.cn/detail?id=ff8081818d736ac1018dc557517c362c
-/

namespace LocalLaw.«江苏省».«扬州市».«扬州市住宅电梯安全管理条例».Extra18

/- 原文
第十八条　业主是住宅电梯的所有权人，依法承担电梯安全运行的相应义务。
-/

/- 产权主体的运行义务。作为住宅电梯所有权人的业主依法承担相应安全运行义务 -/
def residentialElevatorOwnerDuty (propertyOwner elevatorServesResidentialProperty : Bool) : Bool :=
  propertyOwner && elevatorServesResidentialProperty

theorem residentialElevatorOwnerDutyBoundary :
    residentialElevatorOwnerDuty true true = true ∧ residentialElevatorOwnerDuty true false = false := by decide

example : residentialElevatorOwnerDuty true true = true := by decide
example : residentialElevatorOwnerDuty true false = false := by decide

end LocalLaw.«江苏省».«扬州市».«扬州市住宅电梯安全管理条例».Extra18
