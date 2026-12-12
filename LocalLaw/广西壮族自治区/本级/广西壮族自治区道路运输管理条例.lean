import Std

/- 《广西壮族自治区道路运输管理条例》
广西壮族自治区人民代表大会常务委员会 · 索引公布日 2025-11-27，施行日 2025-11-27
https://flk.npc.gov.cn/detail?id=ff8081819aedd63e019b074ff47d38b1
-/

namespace LocalLaw.«广西壮族自治区».«本级».«广西壮族自治区道路运输管理条例»

/- 原文
第九条　道路运输经营者应当建立道路运输车辆的技术档案，县级以上道路运输管理机构应当建立道路运输车辆的管理档案、客运货运驾驶员档案。
道路运输车辆过户、转籍的，其经营者应当向原许可机关申请办理变更手续，并移交车辆技术档案。
-/

/- 道路运输车辆过户、转籍与技术档案。核对车辆过户或转籍时是否向原许可机关申请办理变更手续并移交车辆技术档案。 -/
def vehicleChangeCompliant (ownershipTransfer registrationTransfer
    appliedToOriginalAuthority transferredTechnicalRecords : Bool) : Bool :=
  !(ownershipTransfer || registrationTransfer) ||
    (appliedToOriginalAuthority && transferredTechnicalRecords)

theorem transferRegistrationRequiresApplicationAndRecords (applied transferred : Bool) :
    vehicleChangeCompliant false true applied transferred = (applied && transferred) := by
  rfl

example : vehicleChangeCompliant true false true true = true := by decide
example : vehicleChangeCompliant false true true false = false := by decide
example : vehicleChangeCompliant true true false true = false := by decide

/- 原文
第十二条　出租汽车应当按照乘客指定的目的地选择合理的线路行驶，并按照计价器显示的金额结算运费。
出租汽车载客后，未经乘客同意，不得招揽他人同乘。
出租汽车不得异地经营客运，空车待租不得无故拒载，不得途中甩客。
-/

/- 出租汽车运营和乘客同乘同意。综合核对合理线路、计价器结算、同乘同意以及对异地经营、无故拒载和途中甩客的禁止。 -/
def taxiOperationCompliant (reasonableRoute meterFare carryingPassenger
    solicitsRiders passengerConsents operatesOutsideArea unjustifiedRefusal
    abandonsPassenger : Bool) : Bool :=
  reasonableRoute && meterFare &&
    (!(carryingPassenger && solicitsRiders) || passengerConsents) &&
    !operatesOutsideArea && !unjustifiedRefusal && !abandonsPassenger

theorem noSolicitationWithoutPassengerConsent
    (route fare outside refusal abandonment : Bool) :
    taxiOperationCompliant route fare true true false outside refusal abandonment = false := by
  simp [taxiOperationCompliant]

example : taxiOperationCompliant true true true true true false false false = true := by decide
example : taxiOperationCompliant true true true true false false false false = false := by decide
example : taxiOperationCompliant true true false false false false true false = false := by decide

end LocalLaw.«广西壮族自治区».«本级».«广西壮族自治区道路运输管理条例»
