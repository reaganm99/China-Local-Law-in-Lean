import Std

/- 《新余市养犬管理条例》
新余市人民代表大会常务委员会 · 索引公布日 2025-10-11，施行日 2026-01-01
https://flk.npc.gov.cn/detail?id=ff80818199e72aa4019a299670091070
-/

namespace LocalLaw.«江西省».«新余市».«新余市养犬管理条例»

/- 原文
第十七条　有下列情形之一的，养犬人应当自相关事项发生之日起十五日内，向公安机关申请办理变更登记：
（一）地址发生变动的；
（二）联系方式等信息发生变化的；
（三）法律、法规规定的其他情况。
有下列情形之一的，养犬人应当自相关事项发生之日起十五日内，向公安机关申请办理注销登记：
（一）将所饲养的犬只转让的；
（二）将放弃饲养的犬只送交犬只收容留检场所的；
（三）饲养的犬只死亡或者失踪的；
（四）法律、法规规定的其他情况。
-/

/- 第一款第（一）项。地址变动后，养犬人须在十五日内向公安机关申请变更登记 -/
def addressChangeCompliant (addressChanged appliedToPoliceForChange : Bool) (elapsedDays : Nat) : Prop :=
  addressChanged = true → appliedToPoliceForChange = true ∧ elapsedDays ≤ 15

theorem lateAddressChangeFails (applied : Bool) (days : Nat) (late : 15 < days) :
    ¬ addressChangeCompliant true applied days := by
  intro complies
  exact Nat.not_lt_of_ge (complies rfl).2 late

example : addressChangeCompliant true true 15 := fun _ => ⟨rfl, by decide⟩
example : ¬ addressChangeCompliant true true 16 := lateAddressChangeFails true 16 (by decide)

/- 原文
第二十条　禁止携带犬只进入下列公共场所：
（一）国家机关、群团组织、事业单位等办公场所；
（二）医院、养老院，学校、幼儿园及其他少年儿童活动场所；
（三）体育场馆、博物馆、图书馆、影剧院、文物保护单位等公共文化娱乐场所；
（四）出租汽车、网约车以外的公共交通工具及室内候车场所；
（五）法律、法规规定的其他场所。
前款以外的其他场所的经营者或者管理者，可以划定禁止携带犬只进入的区域，设置禁入标志。
-/

/- 第一款第（四）项。携带犬只不得进入室内候车场所或出租汽车、网约车以外的公共交通工具 -/
def publicTransportDogEntryProhibited
    (withDog indoorWaiting publicVehicle taxi rideHailing : Bool) : Bool :=
  withDog && (indoorWaiting || (publicVehicle && !taxi && !rideHailing))

theorem ordinaryPublicTransportDogEntryProhibited (indoorWaiting : Bool) :
    publicTransportDogEntryProhibited true indoorWaiting true false false = true := by
  cases indoorWaiting <;> rfl

example : publicTransportDogEntryProhibited true true false false false = true := rfl
example : publicTransportDogEntryProhibited true false true true false = false := rfl
example : publicTransportDogEntryProhibited true false true false true = false := rfl

end LocalLaw.«江西省».«新余市».«新余市养犬管理条例»


/- 《新余市养犬管理条例》
新余市人民代表大会常务委员会 · 索引公布日 2025-10-11，施行日 2026-01-01
https://flk.npc.gov.cn/detail?id=ff80818199e72aa4019a299670091070
-/

namespace LocalLaw.«江西省».«新余市».«新余市养犬管理条例».Extra10

/- 原文
第十条　本市行政区域内实行犬只免疫和养犬登记制度。
-/

/- 本市行政区域内的养犬管理制度。本市行政区域内同时实行犬只免疫和养犬登记制度。模型只表示制度适用范围。 -/
inductive DogKeepingSystem where
  | immunization | registration

def dogKeepingSystemApplies (inCity : Bool) (system : DogKeepingSystem) : Bool :=
  match system with
  | .immunization => inCity
  | .registration => inCity

theorem localKeepingSubjectToBothSystems :
    dogKeepingSystemApplies true .immunization = true ∧
    dogKeepingSystemApplies true .registration = true := by decide

example : dogKeepingSystemApplies true .registration = true := by decide
example : dogKeepingSystemApplies false .immunization = false := by decide

/- 原文
第十四条　市人民政府公安机关会同同级农业农村等部门建立养犬管理信息系统，共享养犬管理信息，提供养犬信息服务，实行犬只免疫和登记信息化管理。
-/

/- 市人民政府公安机关会同同级农业农村等部门的信息管理职责。有关部门共同建立养犬管理信息系统，共享管理信息、提供信息服务，并对犬只免疫和登记实施信息化管理。 -/
structure DogInformationActivities where
  publicSecurityParticipates : Bool
  peerAgricultureAndOtherDepartmentsParticipate : Bool
  establishesSystem : Bool
  sharesManagementInformation : Bool
  providesInformationServices : Bool
  managesImmunizationDigitally : Bool
  managesRegistrationDigitally : Bool

def fulfillsDogInformationDuties (a : DogInformationActivities) : Prop :=
  a.publicSecurityParticipates = true ∧
  a.peerAgricultureAndOtherDepartmentsParticipate = true ∧
  a.establishesSystem = true ∧
  a.sharesManagementInformation = true ∧
  a.providesInformationServices = true ∧
  a.managesImmunizationDigitally = true ∧ a.managesRegistrationDigitally = true

theorem informationDutiesRequireBothManagementFunctions (a : DogInformationActivities)
    (h : fulfillsDogInformationDuties a) :
    a.managesImmunizationDigitally = true ∧ a.managesRegistrationDigitally = true :=
  h.2.2.2.2.2

example : fulfillsDogInformationDuties ⟨true, true, true, true, true, true, true⟩ := by
  unfold fulfillsDogInformationDuties
  decide
example : ¬ fulfillsDogInformationDuties ⟨true, true, true, true, true, true, false⟩ := by
  unfold fulfillsDogInformationDuties
  decide

/- 原文
第二十九条　对犬只收容留检场所的无主犬只，经检疫合格，符合养犬条件的养犬人可以免费领养。
-/

/- 犬只收容留检场所内无主犬只的免费领养。符合养犬条件的养犬人可以免费领养收容留检场所内经检疫合格的无主犬只。 -/
def mayAdoptDogForFree (atFacility ownerless quarantinePassed eligibleKeeper : Bool) :
    Prop :=
  atFacility = true ∧ ownerless = true ∧ quarantinePassed = true ∧ eligibleKeeper = true

theorem freeAdoptionRequiresEligibleKeeper (atFacility ownerless quarantinePassed eligibleKeeper : Bool)
    (h : mayAdoptDogForFree atFacility ownerless quarantinePassed eligibleKeeper) :
    eligibleKeeper = true := h.2.2.2

example : mayAdoptDogForFree true true true true := by
  unfold mayAdoptDogForFree
  decide
example : ¬ mayAdoptDogForFree true true false true := by
  unfold mayAdoptDogForFree
  decide

end LocalLaw.«江西省».«新余市».«新余市养犬管理条例».Extra10
