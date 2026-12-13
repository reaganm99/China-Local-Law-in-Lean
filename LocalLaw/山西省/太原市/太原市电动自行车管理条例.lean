import Std

/- 《太原市电动自行车管理条例》
太原市人民代表大会常务委员会 · 索引公布日 2017-12-04，施行日 2018-05-01
https://flk.npc.gov.cn/detail?id=4028abcc612777930161282ac8256dbb
-/

namespace LocalLaw.«山西省».«太原市».«太原市电动自行车管理条例»

/- 原文
第十八条　电动自行车所有权发生转移，当事人办理转移登记的，应当向公安机关交通管理部门提交下列材料，并交验车辆。
1.  原车辆所有人和现车辆所有人的身份证明；
2.  原车辆的号牌、行驶证；
3.  车辆所有权转移的有关证明、凭证。
实行过渡期管理的电动自行车不得转移登记。
-/

/- 电动自行车所有权转移后申请转移登记。提交原车主与现车主身份证明、原号牌与行驶证、所有权转移证明凭证并交验车辆，过渡期车辆不得办理转移登记 -/
def transferRegistrationConditions
    (previousOwnerId currentOwnerId originalPlate originalPermit transferEvidence
      vehiclePresented transitional : Bool) : Bool :=
  !transitional && previousOwnerId && currentOwnerId && originalPlate &&
    originalPermit && transferEvidence && vehiclePresented

theorem transitionVehicleCannotBeRegisteredForTransfer
    (previousOwnerId currentOwnerId originalPlate originalPermit transferEvidence
      vehiclePresented : Bool) :
    transferRegistrationConditions previousOwnerId currentOwnerId originalPlate
      originalPermit transferEvidence vehiclePresented true = false := by
  simp [transferRegistrationConditions]

example : transferRegistrationConditions true true true true true true false = true := rfl
example : transferRegistrationConditions true true true true true true true = false := rfl
example : transferRegistrationConditions true true true true true false false = false := rfl

/- 原文
第二十三条　电动自行车应当经登记并取得公安机关交通管理部门核发的有效号牌、行驶证后，方可上道路行驶。
-/

/- 电动自行车上道路行驶的登记证牌条件。上道路行驶前须登记，并取得公安机关交通管理部门核发的有效号牌及行驶证 -/
def roadUseCredentialConditions (registered validOfficialPlate officialPermit : Bool) : Bool :=
  registered && validOfficialPlate && officialPermit

theorem roadUseRequiresRegistrationAndBothCredentials
    (registered validOfficialPlate officialPermit : Bool)
    (h : roadUseCredentialConditions registered validOfficialPlate officialPermit = true) :
    registered = true ∧ validOfficialPlate = true ∧ officialPermit = true := by
  cases registered <;> cases validOfficialPlate <;> cases officialPermit <;>
    simp_all [roadUseCredentialConditions]

example : roadUseCredentialConditions true true true = true := rfl
example : roadUseCredentialConditions true true false = false := rfl
example : roadUseCredentialConditions true false true = false := rfl

end LocalLaw.«山西省».«太原市».«太原市电动自行车管理条例»


/- 《太原市电动自行车管理条例》
太原市人民代表大会常务委员会 · 索引公布日 2017-12-04，施行日 2018-05-01
https://flk.npc.gov.cn/detail?id=4028abcc612777930161282ac8256dbb
-/

namespace LocalLaw.«山西省».«太原市».«太原市电动自行车管理条例».Extra27

/- 原文
第二十七条　鼓励电动自行车驾驶人采取下列措施，保护人身和财产安全：
1.  佩戴安全头盔;
（二）加装定位装置；
（三）其他安全措施。
-/

/- 全文。鼓励电动自行车驾驶人佩戴头盔、加装定位或采取其他安全措施。 -/
def electricBikeSafetyEncouragement27 (electricBicycleRider safetyHelmet locationDevice otherSafetyMeasure : Bool) : Bool := electricBicycleRider && (safetyHelmet || locationDevice || otherSafetyMeasure)
theorem electricBikeSafetyEncouragement27Positive : electricBikeSafetyEncouragement27 true false true false = true := rfl
example : electricBikeSafetyEncouragement27 true false true false = true := rfl
example : electricBikeSafetyEncouragement27 false false true false = false := rfl

end LocalLaw.«山西省».«太原市».«太原市电动自行车管理条例».Extra27
