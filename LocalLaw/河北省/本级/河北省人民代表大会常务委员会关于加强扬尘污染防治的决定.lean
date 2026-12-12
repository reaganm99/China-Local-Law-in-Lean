import Std

/- 《河北省人民代表大会常务委员会关于加强扬尘污染防治的决定》
河北省人民代表大会常务委员会 · 索引公布日 2018-10-19，施行日 2018-11-01
https://flk.npc.gov.cn/detail?id=2c90e5b9688824190168a754f2ad08de
-/

namespace LocalLaw.«河北省».«本级».«河北省人民代表大会常务委员会关于加强扬尘污染防治的决定»

/- 原文
第五条　环境保护主管部门对本行政区域内的扬尘污染防治实施统一监督管理，协调和督促其他相关部门、单位履行扬尘污染防治管理职责。
住房和城乡建设、国土资源、交通运输、城市管理、工业和信息化等部门在法定职责范围内，做好扬尘污染防治监督管理工作。
-/

/- 第二款相关部门的监管范围。住房城乡建设、国土资源、交通运输、城市管理、工业和信息化等部门，在各自法定职责范围内开展监督管理 -/
inductive OversightDepartment
  | housingAndConstruction | landResources | transportation | urbanManagement
  | industryAndInformationTechnology | otherRelated | unrelated

def sectorOversightDuty (department : OversightDepartment) (withinStatutoryRemit : Prop) : Prop :=
  withinStatutoryRemit ∧
    match department with
    | .unrelated => False
    | _ => True

theorem statutoryRemitRequiredForDepartmentOversight
    (department : OversightDepartment) (withinStatutoryRemit : Prop)
    (duty : sectorOversightDuty department withinStatutoryRemit) :
    withinStatutoryRemit :=
  duty.1

example : sectorOversightDuty .transportation True := ⟨trivial, trivial⟩

example : ¬ sectorOversightDuty .transportation False := by
  intro duty
  exact statutoryRemitRequiredForDepartmentOversight .transportation False duty

/- 原文
第十七条　加强道路养护，对路面严重破损的，应当及时进行修复。
国道、省道、县道道路两侧从事餐饮、住宿、修理等行业的经营者应当在其卫生承包范围内采取防尘措施，防治扬尘污染。
城镇道路应当使用低尘机械化湿式清扫作业方式，进行降尘或者冲洗，其他硬化道路逐步推广低尘机械化湿式清扫作业方式。在容易产生扬尘的路段，增加洒水强度。
采用人工方式清扫的，应当符合作业规范，采取必要防尘措施，进行低尘作业。
城乡结合部的道路保洁管理参照本条第三款、第四款实施。
-/

/- 第二款沿路经营者防尘。国道、省道、县道道路两侧餐饮、住宿、修理等行业的经营者，在其卫生承包范围内采取防尘措施 -/
inductive RoadClass
  | national | provincial | county | otherRoad

inductive BusinessSector
  | foodService | lodging | repairs | otherCovered | outsideScope

def coveredRoad : RoadClass → Bool
  | .national | .provincial | .county => true
  | .otherRoad => false

def coveredBusiness : BusinessSector → Bool
  | .outsideScope => false
  | _ => true

def roadsideDustControlDuty (road : RoadClass) (sector : BusinessSector)
    (besideRoad inSanitationArea : Bool) : Bool :=
  coveredRoad road && coveredBusiness sector && besideRoad && inSanitationArea

theorem roadsideBusinessDutyWithinSanitationArea (road : RoadClass) (sector : BusinessSector)
    (roadCovered : coveredRoad road = true) (businessCovered : coveredBusiness sector = true) :
    roadsideDustControlDuty road sector true true = true := by
  simp [roadsideDustControlDuty, roadCovered, businessCovered]

example : roadsideDustControlDuty .county .repairs true true = true := by decide

example : roadsideDustControlDuty .national .lodging true false = false := by decide

end LocalLaw.«河北省».«本级».«河北省人民代表大会常务委员会关于加强扬尘污染防治的决定»
