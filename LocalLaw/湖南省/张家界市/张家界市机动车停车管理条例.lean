import Std

/- 《张家界市机动车停车管理条例》
张家界市人民代表大会常务委员会 · 索引公布日 2023-04-25，施行日 2023-10-01
https://flk.npc.gov.cn/detail?id=ff80818188c8adb8018900ee46fb2014
-/

namespace LocalLaw.«湖南省».«张家界市».«张家界市机动车停车管理条例»

/- 原文
第七条　市、县（区）自然资源和规划部门应当会同住房城乡建设、公安机关交通管理、城市管理、交通运输、文化旅游广电体育等部门，依据国土空间总体规划，结合城市建设发展和道路交通安全管理的需要，组织编制机动车停车设施专项规划，报本级人民政府批准后公布实施。
-/

/- 停车设施专项规划的批准及公布。专项规划报本级人民政府批准后公布实施。以步骤序号表示时间先后，序号相同不满足先后要求。 -/
def parkingPlanApprovalSequence (approval publication : Nat) : Bool :=
  decide (approval < publication)

theorem approvalMustPrecedePublication (step : Nat) :
    parkingPlanApprovalSequence step step = false := by
  simp [parkingPlanApprovalSequence]

example : parkingPlanApprovalSequence 3 4 = true := rfl
example : parkingPlanApprovalSequence 4 3 = false := rfl

/- 原文
第二十九条　节假日、双休日期间及旅游高峰时期，需要在旅游场所周边增设临时停车场或者临时停车泊位的，旅游场所管理机构可以向公安机关交通管理部门或者人民政府确定的停车场管理机构提出申请，公安机关交通管理部门或者停车场管理机构应当根据情况会同有关单位增设，并根据各自的职责对增设的临时停车场、临时停车位进行监管。
-/

/- 旅游场所管理机构申请增设临时停车设施。在节假日、双休日或旅游高峰时期，有在旅游场所周边增设临时停车场或临时停车泊位的需要时，管理机构可以提出申请。 -/
def mayApplyForTemporaryParking
    (holiday weekend touristPeak needsNearbyCapacity : Bool) : Bool :=
  (holiday || weekend || touristPeak) && needsNearbyCapacity

theorem temporaryParkingNeedRequired :
    mayApplyForTemporaryParking true false false false = false := rfl

example : mayApplyForTemporaryParking false true false true = true := rfl
example : mayApplyForTemporaryParking false false false true = false := rfl

end LocalLaw.«湖南省».«张家界市».«张家界市机动车停车管理条例»
