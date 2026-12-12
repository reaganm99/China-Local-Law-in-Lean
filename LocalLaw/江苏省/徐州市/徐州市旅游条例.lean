import Std

/- 《徐州市旅游条例》
徐州市人民代表大会常务委员会 · 索引公布日 2022-01-20，施行日 2022-03-01
https://flk.npc.gov.cn/detail?id=ff8081817e9b236f017efc5da3e27f95
-/

namespace LocalLaw.«江苏省».«徐州市».«徐州市旅游条例»

/- 原文
第十四条　国有旅游资源可以实行所有权和经营权相分离，自然人、法人和非法人组织可以通过拍卖、招标等方式取得经营权。
-/

/- 国有旅游资源经营权。对国有旅游资源，自然人、法人和非法人组织可以通过拍卖、招标等方式取得经营权。 -/
inductive TourismOperatorKind where
  | naturalPerson | legalPerson | unincorporatedOrganization

def tourismOperatingRightNamedPath (stateOwned : Bool)
    (_operator : TourismOperatorKind) (auction bidding : Bool) : Prop :=
  stateOwned = true ∧ (auction = true ∨ bidding = true)

theorem tourismOperatingRightNamedRoute (bidding : Bool)
    (operator : TourismOperatorKind) :
    tourismOperatingRightNamedPath true operator false bidding ↔ bidding = true := by
  simp [tourismOperatingRightNamedPath]

example : tourismOperatingRightNamedPath true .unincorporatedOrganization false true := by
  unfold tourismOperatingRightNamedPath
  decide

example : ¬ tourismOperatingRightNamedPath false .naturalPerson true false := by
  unfold tourismOperatingRightNamedPath
  decide

/- 原文
第三十四条　节假日、双休日期间，需要在旅游景区周边增设临时停车场或者临时停车位的，景区管理机构可以向公安交通管理部门或者人民政府确定的停车场管理机构提出申请，公安交通管理部门或者停车场管理机构应当根据情况会同有关单位增设，并根据各自的职责对增设的临时停车场、临时停车位进行监管。
-/

/- 景区周边临时停车申请。节假日或双休日期间需要在旅游景区周边增设临时停车场或停车位时，景区管理机构可以向公安交通管理部门或人民政府确定的停车场管理机构申请。 -/
inductive TemporaryParkingRecipient where
  | trafficPolice | designatedParkingAuthority | other
  deriving DecidableEq

def temporaryParkingApplication (holiday weekend nearbyParkingNeeded : Bool)
    (recipient : TemporaryParkingRecipient) : Prop :=
  (holiday = true ∨ weekend = true) ∧ nearbyParkingNeeded = true ∧
    (recipient = .trafficPolice ∨ recipient = .designatedParkingAuthority)

theorem bothTemporaryParkingApplicationRecipients (holiday weekend needed : Bool)
    (period : holiday = true ∨ weekend = true) (need : needed = true) :
    temporaryParkingApplication holiday weekend needed .trafficPolice ∧
      temporaryParkingApplication holiday weekend needed .designatedParkingAuthority :=
  ⟨⟨period, need, Or.inl rfl⟩, ⟨period, need, Or.inr rfl⟩⟩

example : temporaryParkingApplication false true true .designatedParkingAuthority := by
  unfold temporaryParkingApplication
  decide

example : ¬ temporaryParkingApplication true false true .other := by
  unfold temporaryParkingApplication
  decide

example : ¬ temporaryParkingApplication false false true .trafficPolice := by
  unfold temporaryParkingApplication
  decide

end LocalLaw.«江苏省».«徐州市».«徐州市旅游条例»
