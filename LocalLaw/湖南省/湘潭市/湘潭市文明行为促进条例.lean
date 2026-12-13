import Std

/- 《湘潭市文明行为促进条例》
湘潭市人民代表大会 · 索引公布日 2026-11-06，施行日 2026-12-01
https://flk.npc.gov.cn/detail?id=ff808181a1cf065401a1ed69375c764c
-/

namespace LocalLaw.«湖南省».«湘潭市».«湘潭市文明行为促进条例»

/- 原文
第十五条　重点治理下列交通不文明行为：
（一）在禁止鸣喇叭区域、路段、时段鸣喇叭；
（二）在城市道路上未按规定停放非机动车；
（三）行人通过路口或者横穿道路时浏览手持电子设备；
（四）在城市道路上使用电动滑板车、独轮车、平衡车等器械、设备。
-/

/- 第三项行人通行。行人通过路口或者横穿道路时浏览手持电子设备，属于重点治理行为。 -/
def Article15PedestrianGovernanceTarget
    (pedestrian atIntersection crossingRoad browsingHandheld : Bool) : Bool :=
  pedestrian && (atIntersection || crossingRoad) && browsingHandheld

theorem roadCrossingBrowsingIsGovernanceTarget (atIntersection : Bool) :
    Article15PedestrianGovernanceTarget true atIntersection true true = true := by
  simp [Article15PedestrianGovernanceTarget]

example : Article15PedestrianGovernanceTarget true true false true = true := by decide
example : Article15PedestrianGovernanceTarget true false false true = false := by decide
example : Article15PedestrianGovernanceTarget true false true false = false := by decide

/- 原文
第十六条　重点治理下列城市公共秩序不文明行为：
（一）在街道、广场、公园等公共场所娱乐、健身时使用音响设备产生噪声，干扰他人正常生产生活；
（二）违反县级以上人民政府的禁令燃放烟花爆竹；
（三）在公园垂钓、捕捞；
（四）在公交车内饮食、乱扔垃圾，携带除导盲犬之外的犬只乘坐公交车、地铁、城际轨道以及未经驾驶员同意的出租车、网约车。
-/

/- 第四项携犬乘车。导盲犬适用例外。其他犬只乘坐公交、地铁或城际轨道属于重点治理行为，乘出租车或网约车则以未经驾驶员同意为条件。 -/
inductive Article16PassengerMode where
  | bus | metro | intercityRail | taxi | rideHail | other

def Article16DogTravelGovernanceTarget (mode : Article16PassengerMode)
    (carryingDog isGuideDog driverConsents : Bool) : Bool :=
  carryingDog && !isGuideDog &&
    (match mode with
     | .bus | .metro | .intercityRail => true
     | .taxi | .rideHail => !driverConsents
     | .other => false)

theorem guideDogInTaxiIsExempt :
    Article16DogTravelGovernanceTarget .taxi true true false = false := by decide

example : Article16DogTravelGovernanceTarget .rideHail true false false = true := by decide
example : Article16DogTravelGovernanceTarget .rideHail true false true = false := by decide
example : Article16DogTravelGovernanceTarget .metro true false true = true := by decide
example : Article16DogTravelGovernanceTarget .bus false false false = false := by decide

end LocalLaw.«湖南省».«湘潭市».«湘潭市文明行为促进条例»


/- 《湘潭市文明行为促进条例》
湘潭市人民代表大会 · 索引公布日 2026-11-06，施行日 2026-12-01
https://flk.npc.gov.cn/detail?id=ff808181a1cf065401a1ed69375c764c
-/

namespace LocalLaw.«湖南省».«湘潭市».«湘潭市文明行为促进条例».Extra13

/- 原文
第十三条　关爱和尊重空巢老人、留守儿童、失独家庭、残疾人、传染病人和外来务工人员未成年子女等特殊群体，为其平等参与社会生活提供设施、信息和服务便利。
乘坐公共交通工具时，主动为老、弱、病、残、孕及怀抱婴儿的乘客让座。
-/

/- 特殊群体平等参与社会生活与公共交通让座。对原文明列的特殊群体，核验关爱、尊重和设施、信息、服务便利。乘坐公共交通工具时，向原文明列的有需要乘客主动让座。第一款的「等」以是否有其他特殊群体身份作为另行认定的条件。 -/
inductive ParticipationGroup where
  | emptyNestOlderAdult
  | leftBehindChild
  | bereavedOnlyChildFamily
  | personWithDisability
  | personWithCommunicableDisease
  | minorChildOfMigrantWorker
  | otherRecognizedSpecialGroup
  | outsideSpecialGroups

def participationStandardMet
    (group : ParticipationGroup)
    (care respect facilityAccess informationAccess serviceAccess : Bool) : Bool :=
  match group with
  | .outsideSpecialGroups => true
  | _ => care && respect && facilityAccess && informationAccess && serviceAccess

inductive PassengerGroup where
  | older
  | frail
  | ill
  | disabled
  | pregnant
  | holdingInfant
  | outsideListedGroups

def proactiveSeatOfferApplies
    (onPublicTransit otherIsPassenger : Bool) (group : PassengerGroup) : Bool :=
  onPublicTransit && otherIsPassenger &&
    (match group with
    | .outsideListedGroups => false
    | _ => true)

def seatOfferStandardMet
    (onPublicTransit otherIsPassenger : Bool) (group : PassengerGroup)
    (offeredSeatProactively : Bool) : Bool :=
  !proactiveSeatOfferApplies onPublicTransit otherIsPassenger group || offeredSeatProactively

theorem holdingInfantPassengerCoveredOnPublicTransit :
    proactiveSeatOfferApplies true true .holdingInfant = true := rfl

example : participationStandardMet .leftBehindChild true true true true true = true := rfl
example : participationStandardMet .personWithDisability true true true false true = false := rfl
example : seatOfferStandardMet true true .pregnant true = true := rfl
example : seatOfferStandardMet true true .pregnant false = false := rfl
example : proactiveSeatOfferApplies false true .holdingInfant = false := rfl
example : proactiveSeatOfferApplies true false .holdingInfant = false := rfl

end LocalLaw.«湖南省».«湘潭市».«湘潭市文明行为促进条例».Extra13
