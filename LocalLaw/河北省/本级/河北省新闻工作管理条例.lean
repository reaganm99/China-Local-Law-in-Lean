import Std

/- 《河北省新闻工作管理条例》
河北省人民代表大会常务委员会 · 国家库快照版本 4028abcc61277793016128754da53334
https://flk.npc.gov.cn/detail?id=4028abcc61277793016128754da53334
-/

namespace LocalLaw.«河北省».«本级».«河北省新闻工作管理条例»

/- 原文
第十四条　新闻单位建立记者站，由省新闻出版行政管理部门审批。
省新闻出版行政管理部门自收到建立记者站的申请之日起二十日内作出批准或者不予批准的决定
-/

/- 新闻单位设立记者站的审批决定。省新闻出版行政管理部门应于收到申请之日起二十日内作出批准或不予批准决定 -/
inductive StationDecision where
  | pending | approved | denied

def stationDecisionCheck (byProvincialPressAuthority : Bool)
    (elapsedDays : Nat) (decision : StationDecision) : Bool :=
  match decision with
  | .pending => false
  | .approved | .denied => byProvincialPressAuthority && decide (elapsedDays ≤ 20)

theorem provincialApprovalTimelyIff (elapsedDays : Nat) :
    stationDecisionCheck true elapsedDays .approved = true ↔ elapsedDays ≤ 20 := by
  simp [stationDecisionCheck]

example : stationDecisionCheck true 20 .denied = true := rfl
example : stationDecisionCheck true 21 .approved = false := rfl
example : stationDecisionCheck false 20 .approved = false := rfl

/- 原文
第十五条　记者站是新闻单位派出的专门从事新闻采集、组稿、通联业务的机构，不具有法人资格，不得从事广告和其他经营活动。
-/

/- 记者站的业务范围。记者站专门从事新闻采集、组稿和通联，不得从事广告及其他经营活动 -/
inductive StationActivity where
  | newsGathering | commissioning | liaison | advertising | otherBusiness

def stationActivityListed : StationActivity → Bool
  | .newsGathering | .commissioning | .liaison => true
  | .advertising | .otherBusiness => false

theorem businessActivitiesExcluded :
    stationActivityListed .advertising = false ∧
    stationActivityListed .otherBusiness = false :=
  ⟨rfl, rfl⟩

example : stationActivityListed .commissioning = true := rfl
example : stationActivityListed .advertising = false := rfl

end LocalLaw.«河北省».«本级».«河北省新闻工作管理条例»
