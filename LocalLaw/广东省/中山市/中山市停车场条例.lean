import Std

/- 《中山市停车场条例》
中山市人民代表大会常务委员会 · 索引公布日 2019-08-01，施行日 2020-01-01
https://flk.npc.gov.cn/detail?id=ff808081736bb19d01741ee8f55d6fdb
-/

namespace LocalLaw.«广东省».«中山市».«中山市停车场条例»

/- 原文
第九条　新建、改建、扩建下列建筑、场所的，应当配建、增建与停车需求相适应的停车场：
（一）火车站、港口、航空港和公路客运、货运枢纽、轨道交通站场；
（二）学校、幼儿园、体育（场）馆、影（剧）院、图书馆、医院和会展场所；
（三）风景名胜区、公园及其他旅游景点；
（四）其他公共建筑和大（中）型建筑。
-/

/- 所列场所的配建义务。新建、改建或扩建所列场所时，须配建或增建与停车需求相适应的停车场 -/
def additionalParkingRequired (isNew isRebuilt isExpanded isListed : Bool) : Prop :=
  (isNew = true ∨ isRebuilt = true ∨ isExpanded = true) ∧ isListed = true

theorem additionalParkingRequired_iff (isNew isRebuilt isExpanded isListed : Bool) :
    additionalParkingRequired isNew isRebuilt isExpanded isListed ↔
      (isNew = true ∨ isRebuilt = true ∨ isExpanded = true) ∧ isListed = true :=
  Iff.rfl

example : additionalParkingRequired false true false true := by
  unfold additionalParkingRequired
  decide
example : ¬ additionalParkingRequired false true false false := by
  unfold additionalParkingRequired
  decide

/- 原文
第三十四条　违反本条例第十三条第一项至第五项或者第十五条第二款规定，不符合停车场设置规范的，由市公安机关交通管理部门责令限期改正；逾期不改正的，处五千元以上三万元以下罚款。
违反本条例第十三条第六项、第七项规定，未配建或者加装电动汽车充电基础设施的，或者未设置并标明无障碍停车泊位以及配备无障碍设施的，由市城市管理综合执法主管部门责令限期改正；逾期不改正的，处五千元以上三万元以下罚款。
-/

/- 两款罚款的期限和数额。所涉违规经责令限期改正且逾期未改正时，两款罚款区间均为五千元至三万元，含两端 -/
def parkingFineWithinRule
    (coveredViolation correctionOrdered deadlinePassed corrected : Bool) (yuan : Nat) : Prop :=
  coveredViolation = true ∧ correctionOrdered = true ∧ deadlinePassed = true ∧
    corrected = false ∧ 5000 ≤ yuan ∧ yuan ≤ 30000

theorem fineRequiresDeadline (v o d c : Bool) (yuan : Nat)
    (h : parkingFineWithinRule v o d c yuan) : d = true ∧ c = false :=
  ⟨h.2.2.1, h.2.2.2.1⟩

example : parkingFineWithinRule true true true false 30000 := by
  unfold parkingFineWithinRule
  decide
example : ¬ parkingFineWithinRule true true true false 30001 := by
  unfold parkingFineWithinRule
  decide
example : ¬ parkingFineWithinRule true true false false 5000 := by
  unfold parkingFineWithinRule
  decide

end LocalLaw.«广东省».«中山市».«中山市停车场条例»


/- 《中山市停车场条例》
中山市人民代表大会常务委员会 · 索引公布日 2019-08-01，施行日 2020-01-01
https://flk.npc.gov.cn/detail?id=ff808081736bb19d01741ee8f55d6fdb
-/

namespace LocalLaw.«广东省».«中山市».«中山市停车场条例».Extra2

/- 原文
第二条　本条例适用于本市行政区域内停车场的规划、建设、管理及其相关活动，道路旅客运输车辆、道路货物运输车辆的停车场除外。
-/

/- 中山市行政区域内停车场活动。规划、建设、管理及相关活动适用条例，道路旅客运输车辆及道路货物运输车辆的停车场除外。 -/
def parkingRulesApply (inCity coveredActivity passengerTransport freightTransport : Bool) : Bool :=
  inCity && coveredActivity && !passengerTransport && !freightTransport

theorem roadTransportParkingExcluded (passengerTransport freightTransport : Bool)
    (exception : passengerTransport = true ∨ freightTransport = true) :
    parkingRulesApply true true passengerTransport freightTransport = false := by
  rcases exception with h | h
  · simp [parkingRulesApply, h]
  · simp [parkingRulesApply, h]

example : parkingRulesApply true true false false = true := by decide
example : parkingRulesApply true true false true = false := by decide

/- 原文
第二十八条　消防车、救护车、应急抢险车、军警车辆、残疾人本人驾驶的专用车辆以及法律、法规规定应当免收停放服务费的车辆使用道路临时停车泊位的，免于支付道路临时停车泊位使用费。
政府投资建设的停车场对残疾人本人驾驶的专用车辆免收停放服务费。
-/

/- 道路临时停车泊位及政府投资建设的停车场。道路临时停车泊位对条文列明的各类车辆免收使用费。政府投资建设的停车场对残疾人本人驾驶的专用车辆免收停放服务费。 -/
inductive ParkingFacility where
  | temporaryRoadSpace | governmentFundedLot | other
  deriving DecidableEq

def parkingFeeExempt (facility : ParkingFacility)
    (fireEngine ambulance rescueVehicle militaryPolice disabilityVehicle otherwiseExempt : Bool) : Bool :=
  match facility with
  | .temporaryRoadSpace =>
    fireEngine || ambulance || rescueVehicle || militaryPolice || disabilityVehicle || otherwiseExempt
  | .governmentFundedLot => disabilityVehicle
  | .other => false

theorem qualifyingDisabilityVehicleExemptAtBoth
    (fireEngine ambulance rescueVehicle militaryPolice otherwiseExempt : Bool) :
    parkingFeeExempt .temporaryRoadSpace fireEngine ambulance rescueVehicle militaryPolice true otherwiseExempt = true ∧
    parkingFeeExempt .governmentFundedLot fireEngine ambulance rescueVehicle militaryPolice true otherwiseExempt = true := by
  simp [parkingFeeExempt]

example : parkingFeeExempt .temporaryRoadSpace false false false false false true = true := by decide
example : parkingFeeExempt .governmentFundedLot false true false false false false = false := by decide

end LocalLaw.«广东省».«中山市».«中山市停车场条例».Extra2
