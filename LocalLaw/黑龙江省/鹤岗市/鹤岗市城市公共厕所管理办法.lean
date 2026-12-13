import Std

/- 《鹤岗市城市公共厕所管理办法》
鹤岗市人民代表大会常务委员会 · 索引公布日 2022-08-26，施行日 2022-10-01
https://flk.npc.gov.cn/detail?id=ff8081818364d9030183d403630a3aa6
-/

namespace LocalLaw.«黑龙江省».«鹤岗市».«鹤岗市城市公共厕所管理办法»

/- 原文
第二条　本办法适用于本市城市规划区及其他实行城市化管理的区域内公共厕所（以下简称"城市公厕"）的规划、建设、管理和服务。
-/

/- 适用地域与事项。本办法适用于本市城市规划区或者本市其他实行城市化管理区域内公共厕所的规划、建设、管理和服务 -/
inductive FacilityActivity where
  | planning
  | construction
  | management
  | service
  | other

def regulationApplies (inCity inPlanningArea inOtherUrbanManagedArea publicFacility : Bool)
    (activity : FacilityActivity) : Bool :=
  inCity && (inPlanningArea || inOtherUrbanManagedArea) && publicFacility &&
    (match activity with
     | .other => false
     | _ => true)

theorem otherUrbanManagedAreaCovered (inPlanningArea : Bool) :
    regulationApplies true inPlanningArea true true .planning = true ∧
    regulationApplies true inPlanningArea true true .construction = true ∧
    regulationApplies true inPlanningArea true true .management = true ∧
    regulationApplies true inPlanningArea true true .service = true := by
  cases inPlanningArea <;> decide

example : regulationApplies true true false true .service = true := by decide
example : regulationApplies true false false true .service = false := by decide

/- 原文
第二十六条　车站、商场、宾馆、饭店、旅游景区等公共场所及社会窗口服务单位的厕所未免费对外开放的，由城市管理综合执法部门依照《黑龙江省城市市容和环境卫生管理条例》的有关规定予以处罚。
侮辱、殴打保洁人员的，由公安机关依照《中华人民共和国治安管理处罚法》的有关规定予以处罚。
-/

/- 第一款收费或不对外开放。条文所涉公共场所及社会窗口服务单位的厕所未免费对外开放时，由城市管理综合执法部门依据所引条例有关规定处罚 -/
def urbanManagementPenaltyTriggered
    (coveredPlaceToilet openToPublic freeOfCharge : Bool) : Bool :=
  coveredPlaceToilet && !(openToPublic && freeOfCharge)

theorem chargingTriggersPublicToiletPenalty (openToPublic : Bool) :
    urbanManagementPenaltyTriggered true openToPublic false = true := by
  cases openToPublic <;> decide

example : urbanManagementPenaltyTriggered true false true = true := by decide
example : urbanManagementPenaltyTriggered true true true = false := by decide

end LocalLaw.«黑龙江省».«鹤岗市».«鹤岗市城市公共厕所管理办法»


/- 《鹤岗市城市公共厕所管理办法》
鹤岗市人民代表大会常务委员会 · 索引公布日 2022-08-26，施行日 2022-10-01
https://flk.npc.gov.cn/detail?id=ff8081818364d9030183d403630a3aa6
-/

namespace LocalLaw.«黑龙江省».«鹤岗市».«鹤岗市城市公共厕所管理办法».Extra25

/- 原文
第二十五条　城市公厕使用者禁止下列行为：
1.  在墙壁和设施上涂抹、刻画、张贴；
2.  随地吐痰、乱涂乱画；
3.  向便器、便池内倾倒废弃物;
4.  在便池外便溺;
5.  损坏、盗窃设施设备及物资；
6.  将城市公厕设施、水电等资源移作他用；
7.  阻挠保洁人员作业，或者侮辱、殴打保洁人员；
（八）其他不文明的使用行为。
-/

/- 全条。城市公厕使用者不得实施列举行为或其他不文明的使用行为。其他行为是否属于不文明使用作为独立事实输入。 -/
inductive ToiletConduct where
  | markCarveOrPostOnWallsOrFacilities
  | spitOrScribbleIndiscriminately
  | discardWasteIntoToilet
  | relieveOutsideToilet
  | damageOrStealFacilitiesEquipmentOrSupplies
  | divertFacilitiesWaterElectricityOrOtherResources
  | obstructInsultOrBeatCleaners
  | other (uncivilUse : Bool)

def listedConduct : ToiletConduct → Bool
  | .other _ => false
  | _ => true

def prohibitedForToiletUser (isUrbanPublicToiletUser : Bool) (conduct : ToiletConduct) : Bool :=
  isUrbanPublicToiletUser && (listedConduct conduct ||
    match conduct with
    | .other uncivilUse => uncivilUse
    | _ => false)

theorem listedConductProhibitedForUser (conduct : ToiletConduct)
    (listed : listedConduct conduct = true) :
    prohibitedForToiletUser true conduct = true := by
  simp [prohibitedForToiletUser, listed]

example : prohibitedForToiletUser true .discardWasteIntoToilet = true := by decide
example : prohibitedForToiletUser true (.other true) = true := by decide
example : prohibitedForToiletUser true (.other false) = false := by decide
example : prohibitedForToiletUser false .divertFacilitiesWaterElectricityOrOtherResources = false := by decide

end LocalLaw.«黑龙江省».«鹤岗市».«鹤岗市城市公共厕所管理办法».Extra25
