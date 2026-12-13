import Std

/- 《承德市城市供热条例》
承德市人民代表大会常务委员会 · 索引公布日 2023-04-10，施行日 2023-04-10
https://flk.npc.gov.cn/detail?id=ff8081818793d8520187b72d1dd750a5
-/

namespace LocalLaw.«河北省».«承德市».«承德市城市供热条例»

/- 原文
第十一条　城市集中供热设施按照以下规定实施维护、维修、改造和管理。
分户控制的热用户室内的供热设施由热用户负责，室外的供热设施由供热单位负责；未分户控制的热用户室内非共用设施由热用户负责,共用设施由供热单位负责。
供热单位与热用户双方另有约定的，从其约定。
-/

/- 集中供热设施责任划分。双方有另行约定时按约定划分。无约定时，按分户控制、室内外和共用情况划分 -/
inductive HeatingFacility where
  | individuallyControlledIndoor
  | individuallyControlledOutdoor
  | uncontrolledIndoor (shared : Bool)
  | uncontrolledShared
  deriving DecidableEq

inductive HeatingResponsible where
  | heatUser
  | heatingProvider
  deriving DecidableEq

def heatingResponsible (facility : HeatingFacility)
    (agreed : Option HeatingResponsible) : HeatingResponsible :=
  match agreed with
  | some party => party
  | none =>
    match facility with
    | .individuallyControlledIndoor | .uncontrolledIndoor false => .heatUser
    | .individuallyControlledOutdoor | .uncontrolledIndoor true | .uncontrolledShared =>
      .heatingProvider

theorem uncontrolledIndoor_user_iff_notShared (shared : Bool) :
    heatingResponsible (.uncontrolledIndoor shared) none = .heatUser ↔ shared = false := by
  cases shared <;> decide

example : heatingResponsible (.uncontrolledIndoor false) none = .heatUser := by decide
example : heatingResponsible (.uncontrolledIndoor true) none ≠ .heatUser := by decide
example : heatingResponsible .individuallyControlledOutdoor (some .heatUser) =
    .heatUser := by decide

/- 原文
第二十七条　供热设施具备分户关闭条件的，在不影响其他热用户正常用热和共用供热设施安全运行的前提下，热用户可以在供热期开始三十日前向供热企业申请整个供热期暂停供热或者恢复用热，供热企业应当采取措施满足符合条件用户的暂停供热或者恢复用热要求。
-/

/- 全供热期暂停或恢复用热的申请。分户可关闭且不妨碍其他热用户正常用热和共用设施安全运行时，以距供热期开始至少三十日为期限向供热企业申请 -/
def fullSeasonRequest (independentShutoff otherUsersUnaffected sharedFacilitiesSafe : Bool)
    (daysBeforeSeason : Nat) : Prop :=
  independentShutoff = true ∧ otherUsersUnaffected = true ∧ sharedFacilitiesSafe = true ∧
    30 ≤ daysBeforeSeason

theorem fullSeasonRequest_iff_thirtyDays (daysBeforeSeason : Nat) :
    fullSeasonRequest true true true daysBeforeSeason ↔ 30 ≤ daysBeforeSeason := by
  simp [fullSeasonRequest]

example : fullSeasonRequest true true true 30 := by
  unfold fullSeasonRequest
  decide
example : ¬ fullSeasonRequest true true true 29 := by
  unfold fullSeasonRequest
  decide
example : ¬ fullSeasonRequest true false true 31 := by
  unfold fullSeasonRequest
  decide

end LocalLaw.«河北省».«承德市».«承德市城市供热条例»
