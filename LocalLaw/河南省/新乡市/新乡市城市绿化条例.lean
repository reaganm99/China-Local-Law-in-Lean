import Std

/- 《新乡市城市绿化条例》
新乡市人民代表大会常务委员会 · 索引公布日 2025-12-30，施行日 2025-12-30
https://flk.npc.gov.cn/detail?id=ff8081819b697220019b9cbcab04376d
-/

namespace LocalLaw.«河南省».«新乡市».«新乡市城市绿化条例»

/- 原文
第二十九条　批准砍伐城市树木，应当符合下列条件之一：
（一）实施国土空间规划所需要的；
（二）建设工程施工所必需的；
（三）发生严重病虫害已无法挽救或者自然死亡的；
（四）危及人身、建筑物或者其他设施安全的；
（五）妨碍交通、消防、医疗救治、防灾避险的；
（六）密度过大需要间伐、间移的；
（七）改造绿化设施所必需的；
（八）法律、法规规定的其他情形。
-/

/- 批准砍伐城市树木的事由门槛。批准前须具备八项法定事由之一。各输入表示对应事由已完整满足。 -/
def meetsFellingGrounds (spatialPlan construction unavoidableDamageOrDeath
    endangersSafety obstructsProtectedActivity excessiveDensity greenFacilityRenovation
    otherStatutoryGround : Bool) : Bool :=
  spatialPlan || construction || unavoidableDamageOrDeath || endangersSafety ||
    obstructsProtectedActivity || excessiveDensity || greenFacilityRenovation || otherStatutoryGround

theorem constructionNeedMeetsGrounds (spatialPlan damage danger obstruction density
    renovation other : Bool) :
    meetsFellingGrounds spatialPlan true damage danger obstruction density renovation other =
      true := by
  cases spatialPlan <;> rfl

example : meetsFellingGrounds false false false false false true false false = true := rfl
example : meetsFellingGrounds false false false false false false false false = false := rfl

/- 原文
第五十三条　对违反本条例规定的企业给予行政处罚的，作出行政处罚的单位应当按照有关规定将行政处罚信息记入国家企业信用信息公示系统或者其他系统。
-/

/- 企业行政处罚信息录入系统。企业因违反本条例受到行政处罚时，由处罚单位按规定将处罚信息录入国家企业信用信息公示系统或者其他系统。 -/
def recordingDutyApplies (enterprise penalizedForOrdinanceViolation : Bool) : Bool :=
  enterprise && penalizedForOrdinanceViolation

def fulfillsRecordingDuty (enterprise penalizedForOrdinanceViolation byPenalizingAuthority
    enteredNationalSystem enteredOtherAuthorizedSystem : Bool) : Bool :=
  !(recordingDutyApplies enterprise penalizedForOrdinanceViolation) ||
    (byPenalizingAuthority && (enteredNationalSystem || enteredOtherAuthorizedSystem))

theorem authorizedOtherSystemMeetsDuty (enterprise penalizedForOrdinanceViolation : Bool) :
    fulfillsRecordingDuty enterprise penalizedForOrdinanceViolation true false true = true := by
  cases enterprise <;> cases penalizedForOrdinanceViolation <;> rfl

example : fulfillsRecordingDuty true true true true false = true := rfl
example : fulfillsRecordingDuty true true false true false = false := rfl
example : fulfillsRecordingDuty true true true false false = false := rfl

end LocalLaw.«河南省».«新乡市».«新乡市城市绿化条例»


/- 《新乡市城市绿化条例》
新乡市人民代表大会常务委员会 · 索引公布日 2025-12-30，施行日 2025-12-30
https://flk.npc.gov.cn/detail?id=ff8081819b697220019b9cbcab04376d
-/

namespace LocalLaw.«河南省».«新乡市».«新乡市城市绿化条例».Extra56

/- 原文
第五十六条　新乡高新技术产业开发区、新乡经济技术开发区根据市人民政府的授权，依照本条例做好辖区内绿化工作；新乡市平原城乡一体化示范区根据市人民政府的授权，参照本条例做好辖区内绿化工作。
-/

/- 三地的辖区绿化工作。经市人民政府授权，两开发区依照本条例，新乡市平原城乡一体化示范区参照本条例开展辖区绿化 -/
inductive GreeningArea where
  | highTechDevelopmentZone | economicDevelopmentZone | pingyuanDemonstrationZone
  deriving DecidableEq

inductive GreeningMode where
  | underOrdinance | byReferenceToOrdinance
  deriving DecidableEq

def localGreeningMode (area : GreeningArea)
    (cityGovernmentAuthorized withinJurisdiction : Bool) : Option GreeningMode :=
  if cityGovernmentAuthorized && withinJurisdiction then
    match area with
    | .highTechDevelopmentZone | .economicDevelopmentZone => some .underOrdinance
    | .pingyuanDemonstrationZone => some .byReferenceToOrdinance
  else none

theorem authorized_local_greening_modes :
    localGreeningMode .highTechDevelopmentZone true true = some .underOrdinance ∧
    localGreeningMode .economicDevelopmentZone true true = some .underOrdinance ∧
    localGreeningMode .pingyuanDemonstrationZone true true = some .byReferenceToOrdinance := by
  decide

example : localGreeningMode .pingyuanDemonstrationZone true true =
    some .byReferenceToOrdinance := by decide
example : localGreeningMode .pingyuanDemonstrationZone true true ≠
    some .underOrdinance := by decide
example : localGreeningMode .economicDevelopmentZone false true = none := by decide
example : localGreeningMode .highTechDevelopmentZone true false = none := by decide

end LocalLaw.«河南省».«新乡市».«新乡市城市绿化条例».Extra56
