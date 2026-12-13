import Std

/- 《珠海市水上交通安全管理条例》
珠海市人民代表大会常务委员会 · 索引公布日 2010-10-20
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127e3287a2229
-/

namespace LocalLaw.«广东省».«珠海市».«珠海市水上交通安全管理条例»

/- 原文
第十三条　持有有效的三等以上（含三等）海船或三等以上（含三等）内河船舶船长、驾驶员适任证书者，可在其海船或内河船舶适任证书适用的范围内驾驶游艇。
-/

/- 游艇驾驶资格。三等及以上的适用船舶船长或驾驶员证书，在证书有效及驾驶属于其适用范围时可作为驾驶资格。 -/
def mayOperateYacht (valid qualifyingRoleAndGrade withinScope : Bool) : Bool :=
  valid && qualifyingRoleAndGrade && withinScope

theorem certificateScopeLimitsPermission (valid qualifyingRoleAndGrade : Bool) :
    mayOperateYacht valid qualifyingRoleAndGrade false = false := by
  simp [mayOperateYacht]

example : mayOperateYacht true true true = true := rfl
example : mayOperateYacht false true true = false := rfl

/- 原文
第十四条　乘员定额十二人以上的游艇，按照客船进行安全监督管理。
-/

/- 游艇监管门槛。乘员定额达到十二人的游艇按客船实施安全监管。 -/
def supervisedAsPassengerVessel (yacht : Bool) (capacity : Nat) : Bool :=
  yacht && decide (12 ≤ capacity)

theorem capacityThresholdInclusive : supervisedAsPassengerVessel true 12 = true := by decide

example : supervisedAsPassengerVessel true 15 = true := by decide
example : supervisedAsPassengerVessel true 11 = false := by decide

/- 原文
第二十八条　市人民政府安排相应的资金专项用于海上搜救日常工作，并列入财政预算。
-/

/- 海上搜救日常预算。日常海上搜救资金应专项安排并列入财政预算。 -/
def searchAndRescueFunding (earmarked inFiscalBudget : Bool) : Bool :=
  earmarked && inFiscalBudget

theorem allocationNeedsBudgetEntry : searchAndRescueFunding true false = false := rfl

example : searchAndRescueFunding true true = true := rfl
example : searchAndRescueFunding false true = false := rfl

/- 原文
第二十九条　市海上搜救应急预案由市海上搜救中心编制，经市人民政府批准后实施。
-/

/- 海上搜救应急预案。预案由市海上搜救中心编制，经市人民政府批准后实施。 -/
def planCanBeImplemented (preparedByCenter approvedByCity : Bool) : Bool :=
  preparedByCenter && approvedByCity

theorem planRequiresMunicipalApproval (preparedByCenter : Bool) :
    planCanBeImplemented preparedByCenter false = false := by
  simp [planCanBeImplemented]

example : planCanBeImplemented true true = true := rfl
example : planCanBeImplemented false true = false := rfl

end LocalLaw.«广东省».«珠海市».«珠海市水上交通安全管理条例»


/- 《珠海市水上交通安全管理条例》
珠海市人民代表大会常务委员会 · 索引公布日 2010-10-20
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127e3287a2229
-/

namespace LocalLaw.«广东省».«珠海市».«珠海市水上交通安全管理条例».Extra27

/- 原文
第二十七条　市海上搜救中心办公室设在海事机构，负责市海上搜救中心的日常运行管理工作。
-/

/- 搜救办公室设置与职责。市海上搜救中心办公室设在海事机构，并承担运行管理。 -/
def maritimeRescueOfficeAssignment (locatedAtMaritimeAuthority handlesDailyOperationAndManagement : Bool) : Bool :=
  locatedAtMaritimeAuthority && handlesDailyOperationAndManagement

theorem maritimeRescueOfficeAssignmentIff (locatedAtMaritimeAuthority handlesDailyOperationAndManagement : Bool) :
    maritimeRescueOfficeAssignment locatedAtMaritimeAuthority handlesDailyOperationAndManagement = true ↔ locatedAtMaritimeAuthority = true ∧ handlesDailyOperationAndManagement = true := by
  simp [maritimeRescueOfficeAssignment, Bool.and_eq_true]

example : maritimeRescueOfficeAssignment true true = true := by decide
example : maritimeRescueOfficeAssignment false true = false := by decide
example : maritimeRescueOfficeAssignment true false = false := by decide

end LocalLaw.«广东省».«珠海市».«珠海市水上交通安全管理条例».Extra27
