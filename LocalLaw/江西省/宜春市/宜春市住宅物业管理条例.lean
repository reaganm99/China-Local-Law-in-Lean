import Std

/- 《宜春市住宅物业管理条例》
宜春市人民代表大会常务委员会 · 索引公布日 2026-04-07，施行日 2026-04-07
https://flk.npc.gov.cn/detail?id=ff8081819ff54a6401a08a9b10cb3cdb
-/

namespace LocalLaw.«江西省».«宜春市».«宜春市住宅物业管理条例»

/- 原文
第十六条　住宅区内按照规划建设的地上停车库以及不属于人民防空工程的地下停车位，开发建设单位依法取得专有部分权属登记后，方能出售、出租，并应当优先满足本住宅区业主需求。
-/

/- 开发建设单位出售或者出租住宅区内按规划建设的地上停车库。出售、出租前须依法取得专有部分权属登记，并须优先满足本住宅区业主需求。 -/
def compliesWithGroundGarageSaleOrLeaseRequirements
    (registered ownerDemandPrioritized : Bool) : Bool :=
  registered && ownerDemandPrioritized

theorem registrationDoesNotSatisfyOwnerPriority (registered : Bool) :
    compliesWithGroundGarageSaleOrLeaseRequirements registered false = false := by
  simp [compliesWithGroundGarageSaleOrLeaseRequirements]

example : compliesWithGroundGarageSaleOrLeaseRequirements true true = true := rfl
example : compliesWithGroundGarageSaleOrLeaseRequirements false true = false := rfl

/- 原文
第五十条　业主不得违反法律、法规以及管理规约，将住宅改变为经营性用房。业主将住宅改变为经营性用房的，除遵守法律、法规以及管理规约外，应当经有利害关系的业主一致同意。
-/

/- 业主将住宅改变为经营性用房。除遵守法律、法规及管理规约外，还须经有利害关系的业主一致同意。 -/
def satisfiesResidentialConversionRequirements
    (compliesWithLaw compliesWithCovenant unanimousAffectedOwnerConsent : Bool) : Bool :=
  compliesWithLaw && compliesWithCovenant && unanimousAffectedOwnerConsent

theorem missingUnanimityPrecludesCompliance (compliesWithLaw compliesWithCovenant : Bool) :
    satisfiesResidentialConversionRequirements compliesWithLaw compliesWithCovenant false = false := by
  simp [satisfiesResidentialConversionRequirements]

example : satisfiesResidentialConversionRequirements true true true = true := rfl
example : satisfiesResidentialConversionRequirements true false true = false := rfl

end LocalLaw.«江西省».«宜春市».«宜春市住宅物业管理条例»


/- 《宜春市住宅物业管理条例》
宜春市人民代表大会常务委员会 · 索引公布日 2026-04-07，施行日 2026-04-07
https://flk.npc.gov.cn/detail?id=ff8081819ff54a6401a08a9b10cb3cdb
-/

namespace LocalLaw.«江西省».«宜春市».«宜春市住宅物业管理条例».Extra53

/- 原文
第五十三条　住宅区内依法配建的人民防空工程，应当在入口处设置显著标志并明示区域。
禁止买卖或者变相买卖住宅区内依法配建的人民防空工程。经人民防空主管部门批准，人民防空工程平时用作停车位的，可以面向本住宅区业主、物业使用人出租。停车位租赁费收取方应当承担人民防空工程的日常维修、养护、管理责任及费用，使其保持正常使用状态。
-/

/- 第53条第二款，交易禁止、停车位出租及费用责任。住宅区内依法配建工程不得买卖或变相买卖；经主管部门批准平时用作停车位的，可向本住宅区业主、物业使用人出租；租赁费收取方承担日常维修、养护、管理责任及费用并保持正常使用状态 -/
def transactionProhibited (residentialSupportingProject sale disguisedSale : Bool) : Bool :=
  residentialSupportingProject && (sale || disguisedSale)

def mayLeaseParking (residentialSupportingProject approved peacetimeParking
    localOwner localPropertyUser : Bool) : Bool :=
  residentialSupportingProject && (approved && (peacetimeParking &&
    (localOwner || localPropertyUser)))

def mustMaintainParkingProject (projectParkingLease collectsRent : Bool) : Bool :=
  projectParkingLease && collectsRent

theorem mayLeaseParking_iff (residentialSupportingProject approved peacetimeParking
    localOwner localPropertyUser : Bool) :
    mayLeaseParking residentialSupportingProject approved peacetimeParking
      localOwner localPropertyUser = true ↔
      residentialSupportingProject = true ∧ approved = true ∧ peacetimeParking = true ∧
        (localOwner = true ∨ localPropertyUser = true) := by
  simp [mayLeaseParking, Bool.and_eq_true, Bool.or_eq_true]

example : transactionProhibited true false true = true := by decide
example : transactionProhibited false true false = false := by decide
example : mayLeaseParking true true true false true = true := by decide
example : mayLeaseParking true false true true false = false := by decide
example : mayLeaseParking true true true false false = false := by decide
example : mustMaintainParkingProject true true = true := by decide
example : mustMaintainParkingProject true false = false := by decide

end LocalLaw.«江西省».«宜春市».«宜春市住宅物业管理条例».Extra53
