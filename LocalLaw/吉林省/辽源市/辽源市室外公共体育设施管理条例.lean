import Std

/- 《辽源市室外公共体育设施管理条例》
辽源市人民代表大会常务委员会 · 索引公布日 2023-04-10，施行日 2023-06-01
https://flk.npc.gov.cn/detail?id=ff80818187c29b1401882825815b0fbe
-/

namespace LocalLaw.«吉林省».«辽源市».«辽源市室外公共体育设施管理条例»

/- 原文
第二十一条　违反本条例规定，擅自改变室外公共体育设施的功能和用途，侵占体育场地、拆除或者损坏体育器材、设施，妨碍体育设施正常使用的，由体育行政主管部门予以制止，责令改正；侵占、破坏室外公共体育设施的，并可处实际损失五倍以下的罚款。
-/

/- 侵占、破坏室外公共体育设施时可并处的罚款上限。仅刻画侵占或者破坏时并处罚款的适用情形与法定数额上限。 -/
def concurrentFineWithinLimit (occupied damaged : Bool) (loss fine : Nat) : Prop :=
  (occupied = true ∨ damaged = true) ∧ fine ≤ 5 * loss

theorem fine_above_fivefold_loss_exceeds_authorization
    (occupied damaged : Bool) (loss fine : Nat) (h : 5 * loss < fine) :
    ¬ concurrentFineWithinLimit occupied damaged loss fine := by
  intro allowed
  exact Nat.not_lt_of_ge allowed.2 h

example : concurrentFineWithinLimit true false 100 500 := by
  unfold concurrentFineWithinLimit
  decide

example : ¬ concurrentFineWithinLimit false true 100 501 := by
  unfold concurrentFineWithinLimit
  decide

example : ¬ concurrentFineWithinLimit false false 100 500 := by
  unfold concurrentFineWithinLimit
  decide

end LocalLaw.«吉林省».«辽源市».«辽源市室外公共体育设施管理条例»


/- 《辽源市室外公共体育设施管理条例》
辽源市人民代表大会常务委员会 · 索引公布日 2023-04-10，施行日 2023-06-01
https://flk.npc.gov.cn/detail?id=ff80818187c29b1401882825815b0fbe
-/

namespace LocalLaw.«吉林省».«辽源市».«辽源市室外公共体育设施管理条例».Extra13

/- 原文
第十三条　公园、广场、景观绿地等城市市政场所的管理单位是该场所室外公共体育设施的管理单位；乡镇人民政府、街道办事处、村民委员会是自建、体育行政主管部门配建的室外公共体育设施的管理单位；物业服务企业或者其他管理人是住宅小区范围内室外公共体育设施的管理单位。
-/

/- 室外公共体育设施的管理单位。城市市政场所由该场所管理单位管理。乡镇人民政府、街道办事处、村民委员会管理其自建或由体育行政主管部门配建的设施。住宅小区由物业服务企业或其他管理人管理。 -/
inductive LocalSportsBody where
  | townshipGovernment | subdistrictOffice | villageCommittee

inductive SportsInstallation where
  | selfBuilt | allocatedBySportsAuthority | other

inductive SportsFacilityContext where
  | municipalVenue
  | localBody (body : LocalSportsBody) (installation : SportsInstallation)
  | residentialCommunity

inductive SportsManager where
  | venueManager
  | localBody (body : LocalSportsBody)
  | propertyServiceEnterpriseOrOtherManager

def outdoorSportsManager : SportsFacilityContext → Option SportsManager
  | .municipalVenue => some .venueManager
  | .localBody body .selfBuilt | .localBody body .allocatedBySportsAuthority =>
    some (.localBody body)
  | .localBody _ .other => none
  | .residentialCommunity => some .propertyServiceEnterpriseOrOtherManager

theorem localBodiesManageBothConstructionSources (body : LocalSportsBody) :
    outdoorSportsManager (.localBody body .selfBuilt) = some (.localBody body) ∧
    outdoorSportsManager (.localBody body .allocatedBySportsAuthority) =
      some (.localBody body) := ⟨rfl, rfl⟩

example : outdoorSportsManager .municipalVenue = some .venueManager := rfl
example : outdoorSportsManager .residentialCommunity =
    some .propertyServiceEnterpriseOrOtherManager := rfl
example : outdoorSportsManager (.localBody .villageCommittee .other) = none := rfl

end LocalLaw.«吉林省».«辽源市».«辽源市室外公共体育设施管理条例».Extra13
