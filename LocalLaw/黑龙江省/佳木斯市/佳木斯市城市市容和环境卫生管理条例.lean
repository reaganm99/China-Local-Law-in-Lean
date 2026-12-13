import Std

/- 《佳木斯市城市市容和环境卫生管理条例》
佳木斯市人民代表大会常务委员会 · 索引公布日 2022-12-28，施行日 2023-05-01
https://flk.npc.gov.cn/detail?id=ff808181857bbb7601858520a2441288
-/

namespace LocalLaw.«黑龙江省».«佳木斯市».«佳木斯市城市市容和环境卫生管理条例»

/- 原文
第十七条　城市道路及其附属设施应当符合以下规定：
（一）车行道和人行道路面平整，道路无障碍设施及路边石完好；
（二）立交桥、人行过街天桥和地下通道设施完好；
（三）依附道路设置的交通、电信、邮政、电力、消防、供水、排水、燃气、热力、环境卫生、公安交通、人防、园林、道路指示牌等各类设施，应当符合有关设置规范并保持完好、整洁。
前款道路设施出现损毁、移位或者丢失的，有关责任人应当及时维修、更换、清洗或者油饰。
-/

/- 第二款道路设施维护义务。前款城市道路设施损毁、移位或者丢失的，有关责任人负有及时采取该款所列措施的义务 -/
inductive FacilityCondition where
  | damaged | displaced | missing | intact

def timelyFacilityActionRequired (covered : Bool) (condition : FacilityCondition) : Bool :=
  match condition with
  | .damaged | .displaced | .missing => covered
  | .intact => false

theorem listedFacilityIncidentRequiresTimelyAction (covered : Bool)
    (condition : FacilityCondition) (hCovered : covered = true)
    (hIncident : condition ≠ .intact) :
    timelyFacilityActionRequired covered condition = true := by
  cases condition with
  | damaged | displaced | missing => exact hCovered
  | intact => exact False.elim (hIncident rfl)

example : timelyFacilityActionRequired true .missing = true := rfl
example : timelyFacilityActionRequired false .damaged = false := rfl
example : timelyFacilityActionRequired true .intact = false := rfl

/- 原文
第三十六条　有下列行为之一的，由市容环境卫生行政主管部门按照以下规定处理：
（一）违反本条例第二十条第二款规定，设置隔离锥、绳索、禁停牌等障碍物侵占人行道公共停车泊位的，责令停止违法行为、限期改正；逾期未改正或者继续违法行为的，处以每车位200元罚款；
（二）违反本条例第二十条第三款规定，在人行道公共停车泊位经营性展示车辆或者长期停放车辆，妨碍他人使用的，责令限期改正；逾期未改正的，处以每车位200元罚款;
（三）违反本条例第二十一条规定，架空管线不符合城市容貌标准或者在政府确定的主要街道、重点区域公共场所上空新建架空管线设施的，责令限期改正，可以处2000元以上10000元以下罚款；
-/

/- 第一、二项公共停车泊位罚款。仅在本条例罚则适用时计算。障碍侵占逾期未改正或继续违法可触发应处罚款，展示或长期停放妨碍他人使用则以逾期未改正为罚款条件，均按每车位二百元计 -/
inductive PublicParkingViolation where
  | obstruction
  | interferingDisplayOrLongStay

def publicParkingFine (localPenaltyApplies : Bool) (violation : PublicParkingViolation)
    (overdueUncorrected continuedViolation : Bool) (spaces : Nat) : Option Nat :=
  let trigger :=
    match violation with
    | .obstruction => overdueUncorrected || continuedViolation
    | .interferingDisplayOrLongStay => overdueUncorrected
  if localPenaltyApplies && trigger then some (spaces * 200) else none

theorem overduePublicParkingFineUsesSpaceCount (localPenaltyApplies overdueUncorrected
    continuedViolation : Bool) (violation : PublicParkingViolation) (spaces : Nat)
    (hLocal : localPenaltyApplies = true) (hOverdue : overdueUncorrected = true) :
    publicParkingFine localPenaltyApplies violation overdueUncorrected continuedViolation
      spaces = some (spaces * 200) := by
  cases violation <;> simp [publicParkingFine, hLocal, hOverdue]

example : publicParkingFine true .obstruction false true 3 = some 600 := rfl
example : publicParkingFine true .interferingDisplayOrLongStay false true 3 = none := rfl
example : publicParkingFine false .obstruction true true 3 = none := rfl

end LocalLaw.«黑龙江省».«佳木斯市».«佳木斯市城市市容和环境卫生管理条例»
