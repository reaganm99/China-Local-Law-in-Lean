import Std

/- 《盘锦市机动车停放管理条例》
盘锦市人民代表大会常务委员会 · 索引公布日 2024-10-09，施行日 2024-12-01
https://flk.npc.gov.cn/detail?id=ff808181927f12760193519d64605d85
-/

namespace LocalLaw.«辽宁省».«盘锦市».«盘锦市机动车停放管理条例»

/- 原文
第十二条　居住区现有停车设施不能满足停车需要的，在不影响道路通行、消防安全，并且符合法律、法规的前提下，经业主依法共同决定，可以在业主共有部分的场地、道路设置业主共有的停车泊位。
居住区及周边停车设施无法满足停车需求的，在符合安全管理和基本通行条件下，公安机关交通管理部门可以在居住区周边支路及其等级以下的道路依法设置停车泊位。
-/

/- 第一款。在业主共有场地或道路设置共有泊位，须有停车不足、通行和消防均不受影响、合法及业主依法共同决定等条件 -/
def sharedParkingEligible (shortage accessUnaffected fireSafetyUnaffected lawful jointDecision commonSite : Bool) : Prop :=
  shortage = true ∧ accessUnaffected = true ∧ fireSafetyUnaffected = true ∧
    lawful = true ∧ jointDecision = true ∧ commonSite = true

theorem sharedSpaceKeepsAccess (shortage access fireSafety lawful decision site : Bool)
    (eligible : sharedParkingEligible shortage access fireSafety lawful decision site) :
    access = true ∧ fireSafety = true :=
  ⟨eligible.2.1, eligible.2.2.1⟩

example : sharedParkingEligible true true true true true true := by
  unfold sharedParkingEligible
  decide
example : ¬ sharedParkingEligible true true true true false true := by
  unfold sharedParkingEligible
  decide

/- 原文
第十八条　任何单位和个人不得在下列区域停放机动车：
（一）在设有禁停标志、标线的路段，在机动车道与非机动车道、人行道之间设有隔离设施的路段以及人行横道、施工地段；
（二）交叉路口、铁路道口、急弯路、宽度不足四米的窄路、桥梁、陡坡、隧道以及距离上述地点五十米以内的路段；
（三）公共汽车站、急救站、加油站、加气站、消防栓或者消防队（站）门前以及距离上述地点三十米以内的路段，除使用上述设施的以外；
（四）法律、法规规定的其他禁止停车的区域。
上述区域应当设置禁停标志，并根据需要设置电子监控设施。
-/

/- 第一款第三项。列明设施门前或其三十米以内禁止停车，使用该设施的情形适用本项例外 -/
def facilityParkingProhibited (listedFacility atEntrance usingFacility : Bool) (distanceMetres : Nat) : Prop :=
  listedFacility = true ∧ (atEntrance = true ∨ distanceMetres ≤ 30) ∧ usingFacility = false

theorem facilityUseException (listedFacility entrance : Bool) (distanceMetres : Nat) :
    ¬ facilityParkingProhibited listedFacility entrance true distanceMetres := by
  intro prohibited
  cases prohibited.2.2

example : facilityParkingProhibited true false false 30 := by
  unfold facilityParkingProhibited
  decide
example : ¬ facilityParkingProhibited true false false 31 := by
  unfold facilityParkingProhibited
  decide
example : ¬ facilityParkingProhibited true true true 0 := by
  unfold facilityParkingProhibited
  decide

/- 原文
第二十二条　违反本条例第十八条第一款、第十九条第（一）项规定的，公安机关交通管理部门可以指出违法行为，并予以口头警告，令其立即驶离。
机动车驾驶人不在现场或者虽在现场但拒绝立即驶离，妨碍其他车辆、行人通行的，处一百元罚款，并可以将该机动车拖移至不妨碍交通的地点或者公安机关交通管理部门指定的地点停放。公安机关交通管理部门拖车不得向当事人收取费用，并应当及时告知当事人停放地点。
-/

/- 第二款罚款部分。相关违法停车妨碍通行，且驾驶人不在场或在场拒绝立即驶离时，处罚一百元 -/
def parkingFineAmount (coveredViolation obstructs driverPresent refusesToLeave : Bool) : Nat :=
  if coveredViolation && obstructs && (!driverPresent || refusesToLeave) then 100 else 0

theorem noFineWhenPresentAndCompliant (coveredViolation obstructs : Bool) :
    parkingFineAmount coveredViolation obstructs true false = 0 := by
  cases coveredViolation <;> cases obstructs <;> decide

example : parkingFineAmount true true false false = 100 := by decide
example : parkingFineAmount true true true true = 100 := by decide
example : parkingFineAmount true false false false = 0 := by decide

end LocalLaw.«辽宁省».«盘锦市».«盘锦市机动车停放管理条例»


/- 《盘锦市机动车停放管理条例》
盘锦市人民代表大会常务委员会 · 索引公布日 2024-10-09，施行日 2024-12-01
https://flk.npc.gov.cn/detail?id=ff808181927f12760193519d64605d85
-/

namespace LocalLaw.«辽宁省».«盘锦市».«盘锦市机动车停放管理条例».Extra5

/- 原文
第五条　公安机关交通管理、自然资源、发展改革、住房和城乡建设、民政、城市管理行政执法、市场监督管理、应急管理、交通运输等部门，按照各自职责，做好机动车停放管理的相关工作。
-/

/- 全文。列举的部门在各自职责内承担机动车停放管理相关工作，其他部门可依法具有相关职责。 -/
inductive ParkingAuthority where
  | trafficPolice | naturalResources | developmentReform | housingConstruction
  | civilAffairs | urbanEnforcement | marketRegulation | emergencyManagement
  | transport | other
  deriving DecidableEq

def parkingManagementDuty (authority : ParkingAuthority)
    (withinRemit otherRelevantDepartment : Bool) : Bool :=
  withinRemit && (authority != .other || otherRelevantDepartment)

theorem naturalResourcesWithinRemit (withinRemit : Bool) :
    parkingManagementDuty .naturalResources withinRemit false = withinRemit := by
  cases withinRemit <;> decide

example : parkingManagementDuty .trafficPolice true false = true := by decide
example : parkingManagementDuty .transport false false = false := by decide
example : parkingManagementDuty .other true true = true := by decide
example : parkingManagementDuty .other true false = false := by decide

end LocalLaw.«辽宁省».«盘锦市».«盘锦市机动车停放管理条例».Extra5
