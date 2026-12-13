import Std

/- 《广州市公园条例》
广州市人民代表大会常务委员会 · 索引公布日 2020-08-20，施行日 2020-08-20
https://flk.npc.gov.cn/detail?id=ff808181927f0e7b0193b969ff207b2a
-/

namespace LocalLaw.«广东省».«广州市».«广州市公园条例»

/- 原文
第十三条　在已经审定建设工程设计方案总平面图的公园内，建设用于休憩的亭、台、廊、榭、景观水池、无上盖游泳池、雕塑和园林小品、大门、门卫房、厕所等非经营性的建（构）筑物，可以免于申领建设工程规划许可证，但是应当根据市容环境卫生标准和相关主管部门的要求进行建设。
-/

/- 许可豁免及建设义务。总平面图经审定、属于规定类型且非经营性的公园建构筑物可免申领工程规划许可证，仍应遵守市容环境卫生标准与主管部门要求 -/
def parkPlanningPermitExempt (layoutApproved listedType commercial : Bool) : Prop :=
  layoutApproved = true ∧ listedType = true ∧ commercial = false

def exemptParkConstructionCompliant
    (layoutApproved listedType commercial sanitationMet agencyRequirementsMet : Bool) : Prop :=
  parkPlanningPermitExempt layoutApproved listedType commercial ∧
    sanitationMet = true ∧ agencyRequirementsMet = true

theorem commercialParkStructureNotExempt (layoutApproved listedType : Bool) :
    ¬ parkPlanningPermitExempt layoutApproved listedType true := by
  intro exemption
  exact Bool.noConfusion exemption.2.2

example : exemptParkConstructionCompliant true true false true true := by
  unfold exemptParkConstructionCompliant parkPlanningPermitExempt
  decide
example : ¬ exemptParkConstructionCompliant true true false false true := by
  unfold exemptParkConstructionCompliant parkPlanningPermitExempt
  decide

/- 原文
第三十六条　公园内禁止车辆进入停车场以外的区域，但下列车辆除外：
（一）老、幼、病、残者专用的非机动车；
（二）公园内专用蓄电池观光车辆；
（三）公园内施工、养护等作业车辆；
（四）执行公务的公安、消防、救护、抢险等车辆。
设有自行车道的公园，应当允许未安装动力装置的自行车进入。
准许进入公园的车辆，应当按照公园管理机构规定的速度和路线行驶，在指定的地点停放，停放时必须熄火，但执行紧急任务的公务车辆除外。
-/

/- 全条。分别规定停车场外准入例外、自行车准入及车辆获准入园后的行驶、停放条件 -/
inductive ParkVehicle where
  | dedicatedNonMotor | parkBatteryTour | parkWork | officialDuty
  | unpoweredBicycle | other

def parkVehicleAllowedOutsideParking (vehicle : ParkVehicle) (bikeLane : Bool) : Bool :=
  match vehicle with
  | .dedicatedNonMotor | .parkBatteryTour | .parkWork | .officialDuty => true
  | .unpoweredBicycle => bikeLane
  | .other => false

def admittedParkVehicleCompliant (speedMet routeMet designatedParking
    engineOff emergencyOfficialDuty : Bool) : Prop :=
  speedMet = true ∧ routeMet = true ∧ designatedParking = true ∧
    (engineOff = true ∨ emergencyOfficialDuty = true)

theorem unpoweredBicycleAllowedWithLane :
    parkVehicleAllowedOutsideParking .unpoweredBicycle true = true := rfl

example : admittedParkVehicleCompliant true true true false true := by
  unfold admittedParkVehicleCompliant
  decide
example : parkVehicleAllowedOutsideParking .unpoweredBicycle false = false ∧
    ¬ admittedParkVehicleCompliant true true true false false := by
  unfold admittedParkVehicleCompliant
  decide

/- 原文
第五十七条　违反本条例第三十七条规定，携带犬只进入犬只禁入的公园的，由公安机关责令改正，可以并处五十元以上二百元以下罚款；携带其他宠物进入宠物禁入的公园的，由园林行政主管部门给予警告，责令改正，可以并处五十元以上二百元以下罚款。
-/

/- 全条。对违反第三十七条的两类入园行为，按宠物类别确定责令改正的机关及警告措施，均可并处同一幅度罚款 -/
inductive ProhibitedParkPetEntry where
  | dog | otherPet

inductive ParkPetAuthority where
  | publicSecurity | gardenAdministration
  deriving DecidableEq

def parkPetCorrectionAndWarning (entry : ProhibitedParkPetEntry) : ParkPetAuthority × Bool :=
  match entry with
  | .dog => (.publicSecurity, false)
  | .otherPet => (.gardenAdministration, true)

def mayAddParkPetFine (_entry : ProhibitedParkPetEntry) (yuan : Nat) : Prop :=
  50 ≤ yuan ∧ yuan ≤ 200

theorem parkPetFineRangeSameForBothViolations (yuan : Nat) :
    mayAddParkPetFine .dog yuan ↔ mayAddParkPetFine .otherPet yuan := Iff.rfl

example : parkPetCorrectionAndWarning .otherPet = (.gardenAdministration, true) ∧
    mayAddParkPetFine .otherPet 200 := by
  unfold mayAddParkPetFine
  decide
example : parkPetCorrectionAndWarning .dog = (.publicSecurity, false) ∧
    ¬ mayAddParkPetFine .dog 201 := by
  unfold mayAddParkPetFine
  decide

end LocalLaw.«广东省».«广州市».«广州市公园条例»
