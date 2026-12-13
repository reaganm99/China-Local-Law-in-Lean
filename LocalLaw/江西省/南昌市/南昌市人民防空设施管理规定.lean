import Std

/- 《南昌市人民防空设施管理规定》
南昌市人民代表大会常务委员会 · 国家库快照版本 4028abcc612777930161281a854b5b82
https://flk.npc.gov.cn/detail?id=4028abcc612777930161281a854b5b82
-/

namespace LocalLaw.«江西省».«南昌市».«南昌市人民防空设施管理规定»

/- 原文
第五条　市人民防空主管部门负责全市人民防空设施监督管理工作；县、区人民防空主管部门按照职责分工负责本辖区人民防空设施监督管理工作。
有关行政管理部门在各自的职责范围内负责有关的人民防空设施监督管理工作。 
-/

/- 一般行政监督职责。市级主管部门负责全市监督管理，县区主管部门依分工负责本辖区监督管理，有关行政管理部门依各自职责负责。 -/
inductive OversightAuthority where
  | municipal | district | other

def hasOversightResponsibility (authority : OversightAuthority)
    (inLocalArea assignedDuty withinDepartmentDuties : Bool) : Bool :=
  match authority with
  | .municipal => true
  | .district => inLocalArea && assignedDuty
  | .other => withinDepartmentDuties

theorem districtRequiresBothConditions (inLocalArea assignedDuty withinDepartmentDuties : Bool) :
    hasOversightResponsibility .district inLocalArea assignedDuty withinDepartmentDuties = true ↔
      inLocalArea = true ∧ assignedDuty = true := by
  cases inLocalArea <;> cases assignedDuty <;> simp [hasOversightResponsibility]

example : hasOversightResponsibility .district true true false = true := by decide
example : hasOversightResponsibility .district false true true = false := by decide

/- 原文
第十九条　人民防空主管部门工作人员玩忽职守、滥用职权、徇私舞弊构成犯罪的，依法追究刑事责任；不构成犯罪的，依法给予行政处分。

-/

/- 工作人员责任。适用本条的职务违法行为构成犯罪时依法追究刑事责任，否则依法给予行政处分。 -/
inductive StaffConsequence where
  | criminalLiability | administrativeDiscipline
  deriving DecidableEq

def staffConsequence (listedMisconduct constitutesCrime : Bool) : Option StaffConsequence :=
  if listedMisconduct then
    some (if constitutesCrime then .criminalLiability else .administrativeDiscipline)
  else none

theorem noncriminalListedMisconductReceivesDiscipline
    (listedMisconduct constitutesCrime : Bool) :
    staffConsequence listedMisconduct constitutesCrime = some .administrativeDiscipline ↔
      listedMisconduct = true ∧ constitutesCrime = false := by
  cases listedMisconduct <;> cases constitutesCrime <;> decide

example : staffConsequence true false = some .administrativeDiscipline := by decide
example : staffConsequence true true = some .criminalLiability := by decide

end LocalLaw.«江西省».«南昌市».«南昌市人民防空设施管理规定»


/- 《南昌市人民防空设施管理规定》
南昌市人民代表大会常务委员会 · 国家库快照版本 4028abcc612777930161281a854b5b82
https://flk.npc.gov.cn/detail?id=4028abcc612777930161281a854b5b82
-/

namespace LocalLaw.«江西省».«南昌市».«南昌市人民防空设施管理规定».Extra3

/- 原文
第三条　本规定所称人民防空设施包括人民防空工程和人民防空通信、警报设施。
人民防空工程包括为保障战时人员与物资掩蔽、人民防空指挥、医疗救护等而单独修建的地下防护建筑，以及结合地面建筑修建的战时可用于防空的地下室。
人民防空通信、警报设施，是指用于战时防空与平时防灾的指挥通信、警报信号发放、控制设备及相关的通信、供电线路、构筑物等附属设施，包括无线电台、天线、交换机、通信线缆、供电设备、电源线、终端设备、警报控制设备、警报器、警报支架、警报控制箱、防雨棚等。

-/

/- 设施行政定义节选。人防工程和人防通信警报设施归入统一行政类别，并包括相关附属设施。 -/
inductive FacilityCategory where
  | civilDefenseWorks | communicationsAndWarning | coveredAttachments | unrelated
  deriving DecidableEq
def civilDefenseFacility (category : FacilityCategory) : Bool := category != .unrelated
theorem civilDefenseFacilityCategories :
    civilDefenseFacility .civilDefenseWorks = true ∧ civilDefenseFacility .communicationsAndWarning = true := by decide
example : civilDefenseFacility .coveredAttachments = true := by decide
example : civilDefenseFacility .unrelated = false := by decide

/- 原文
第七条　扩建、改建、加固改造以及拆除人民防空工程所需费用由建设单位承担。

-/

/- 工程费用承担。扩建、改建、加固改造或拆除的费用由建设单位承担。 -/
def civilDefenseProjectExpense (listedChangesToCivilDefenseWorks constructionUnitPays : Bool) : Bool :=
  !(listedChangesToCivilDefenseWorks) || (constructionUnitPays)
theorem civilDefenseProjectExpenseRequired (constructionUnitPays : Bool) :
    civilDefenseProjectExpense true constructionUnitPays = true ↔ constructionUnitPays = true := by
  simp [civilDefenseProjectExpense]
example : civilDefenseProjectExpense true true = true := by decide
example : civilDefenseProjectExpense true false = false := by decide

/- 原文
第十条　新建、改建、扩建地面设施不得妨碍人民防空工程出入口、通风口及其附属设施和人民防空通信、警报设施的安全、使用。

-/

/- 地面设施建设限制。新建改建扩建地面设施不得妨碍所列人防设施安全和使用。 -/
def surfaceProjectLimits (newRenovatedOrExpandedSurfaceFacility doesNotInterfereWithSafetyOrUseOfProtectedFacilities : Bool) : Bool :=
  !(newRenovatedOrExpandedSurfaceFacility) || (doesNotInterfereWithSafetyOrUseOfProtectedFacilities)
theorem surfaceProjectLimitsRequired (doesNotInterfereWithSafetyOrUseOfProtectedFacilities : Bool) :
    surfaceProjectLimits true doesNotInterfereWithSafetyOrUseOfProtectedFacilities = true ↔ doesNotInterfereWithSafetyOrUseOfProtectedFacilities = true := by
  simp [surfaceProjectLimits]
example : surfaceProjectLimits true true = true := by decide
example : surfaceProjectLimits true false = false := by decide

/- 原文
第十三条　拆除人民防空工程，建设单位应当自拆除申请批准之日起一年内，按照人民防空主管部门和城市规划部门就近确定的位置予以补建。
补建人民防空工程的抗力等级，按照下列规定确定：
（一）拆除等级人民防空工程，应当补建不低于原等级的人民防空工程；
（二）拆除非等级人民防空工程，应当补建等级以上的人民防空工程。
补建人民防空工程的建筑面积不得小于拆除的人民防空工程建筑面积，不得代替应建防空地下室建筑面积。
因地质条件复杂、不符合城市规划或者拆除的建筑面积小于一个防护单元等原因难以就近补建的，应当按照实际造价缴纳人民防空工程补偿费，由人民防空主管部门组织易地建设。

-/

/- 补建时限及面积节选。拆除获批一年内原则上按确定位置补建，面积不得减小且不能充抵另应建设面积。法定难以就近补建情形按实际造价缴费后异地建设。 -/
def civilDefenseReplacementCompliance (removedArea replacementArea : Nat) (withinOneYear prescribedLocation offsetsOtherRequiredArea : Bool) : Bool :=
  decide (removedArea ≤ replacementArea) && withinOneYear && prescribedLocation && !offsetsOtherRequiredArea
def relocationConstructionPath (localReplacementImpossible actualCostPaid authorityOrganizesConstruction : Bool) : Bool :=
  localReplacementImpossible && actualCostPaid && authorityOrganizesConstruction
theorem replacementAreaCannotBeReduced (removedArea replacementArea : Nat) :
    civilDefenseReplacementCompliance removedArea replacementArea true true false = true ↔
    removedArea ≤ replacementArea := by simp [civilDefenseReplacementCompliance]
example : civilDefenseReplacementCompliance 20 20 true true false = true := by decide
example : civilDefenseReplacementCompliance 20 19 true true false = false := by decide
example : relocationConstructionPath true false true = false := by decide

end LocalLaw.«江西省».«南昌市».«南昌市人民防空设施管理规定».Extra3
