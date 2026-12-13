import Std

/- 《石家庄市实施《中华人民共和国工会法》办法》
石家庄市人民代表大会常务委员会 · 索引公布日 2024-09-30，施行日 2024-09-30
https://flk.npc.gov.cn/detail?id=ff808181927f12760192adbb74480560
-/

namespace LocalLaw.«河北省».«石家庄市».«石家庄市实施《中华人民共和国工会法》办法»

/- 原文
第十一条　市、县（市、区）总工会、产业工会具有社会团体法人资格。基层工会组织具备《中华人民共和国民法典》规定的法人条件的，按照属地原则，根据工会组织、经费收缴关系，由基层工会提出申请，经县级以上总工会核准登记后，即具有社会团体法人资格。
-/

/- 基层工会登记取得法人资格。基层工会具备民法典规定的法人条件，按属地原则和组织、经费收缴关系提出申请，经县级以上总工会核准登记后取得社会团体法人资格 -/
def grassrootsAcquiresLegalPersonhood
    (civilCodeConditions properTerritorialAndUnionRelationship
      appliedByGrassrootsUnion registeredByFederationAtOrAboveCounty : Bool) : Bool :=
  civilCodeConditions && properTerritorialAndUnionRelationship &&
    appliedByGrassrootsUnion && registeredByFederationAtOrAboveCounty

theorem applicationAloneDoesNotConferLegalPersonhood :
    grassrootsAcquiresLegalPersonhood true true true false = false := by decide

example : grassrootsAcquiresLegalPersonhood true true true true = true := by decide
example : grassrootsAcquiresLegalPersonhood false true true true = false := by decide

/- 原文
第十九条　县级以上人民政府与同级工会，每年至少召开一次联席会议，通报政府的重要工作部署和实施措施，研究工会反映的职工群众的意见和要求。
-/

/- 县级以上人民政府和同级工会联席会议频次。该层级的政府和同级工会每年须召开至少一次联席会议 -/
def annualMeetingFrequencyFallsShort
    (countyOrAbove sameLevelUnion : Bool) (jointMeetings : Nat) : Prop :=
  countyOrAbove = true ∧ sameLevelUnion = true ∧ jointMeetings < 1

theorem applicableFrequencyFallsShortIffZero (jointMeetings : Nat) :
    annualMeetingFrequencyFallsShort true true jointMeetings ↔ jointMeetings = 0 := by
  cases jointMeetings <;> simp [annualMeetingFrequencyFallsShort]

example : annualMeetingFrequencyFallsShort true true 0 := by
  unfold annualMeetingFrequencyFallsShort
  decide
example : ¬ annualMeetingFrequencyFallsShort true true 1 := by
  unfold annualMeetingFrequencyFallsShort
  decide

end LocalLaw.«河北省».«石家庄市».«石家庄市实施《中华人民共和国工会法》办法»


/- 《石家庄市实施《中华人民共和国工会法》办法》
石家庄市人民代表大会常务委员会 · 索引公布日 2024-09-30，施行日 2024-09-30
https://flk.npc.gov.cn/detail?id=ff808181927f12760192adbb74480560
-/

namespace LocalLaw.«河北省».«石家庄市».«石家庄市实施《中华人民共和国工会法》办法».Extra5

/- 原文
第五条　工会各级组织以宪法为根本活动准则，按照《中华人民共和国工会法》和《中国工会章程》独立自主地开展工作，依法行使权利和履行义务。
-/

/- 工会活动准则与依法独立开展工作。各级工会以宪法为根本活动准则，依工会法及中国工会章程独立开展工作，依法行权履责 -/
def unionActivityStandards (constitution unionLaw charter : Bool) : Bool :=
  constitution && unionLaw && charter

theorem charter_is_required_for_union_activity (constitution unionLaw : Bool) :
    unionActivityStandards constitution unionLaw false = false := by
  cases constitution <;> cases unionLaw <;> decide

example : unionActivityStandards true true true = true := by decide
example : unionActivityStandards true true false = false := by decide

/- 原文
第十三条　工会设女职工委员会。女会员不足十人的基层工会设女职工委员。
-/

/- 女职工委员会和委员设置。工会设女职工委员会，女会员不足十人的基层工会设女职工委员 -/
inductive WomensRepresentation where
  | committee | individualMember
  deriving DecidableEq

def womensRepresentation (grassroots : Bool) (womenMembers : Nat) : WomensRepresentation :=
  if grassroots && decide (womenMembers < 10) then .individualMember else .committee

theorem grassroots_member_threshold (womenMembers : Nat) :
    womensRepresentation true womenMembers = .individualMember ↔ womenMembers < 10 := by
  by_cases h : womenMembers < 10 <;> simp [womensRepresentation, h]

example : womensRepresentation true 9 = .individualMember := by decide
example : womensRepresentation true 10 = .committee := by decide

/- 原文
第二十六条　根据政府委托，工会与有关部门共同做好劳动模范和先进生产（工作）者的评选、表彰、培养和管理工作。
-/

/- 政府委托下共同履行劳模和先进工作者管理职责。受政府委托时工会与有关部门共同评选、表彰、培养和管理劳动模范与先进生产工作者 -/
inductive Honoree where
  | modelWorker | advancedProducerOrWorker | other

def jointHonoreeDuty (governmentEntrusted : Bool) : Honoree → Bool
  | .modelWorker | .advancedProducerOrWorker => governmentEntrusted
  | .other => false

theorem entrustment_covers_both_honoree_categories (entrusted : Bool)
    (h : entrusted = true) :
    jointHonoreeDuty entrusted .modelWorker = true ∧
    jointHonoreeDuty entrusted .advancedProducerOrWorker = true := by
  subst entrusted
  decide

example : jointHonoreeDuty true .advancedProducerOrWorker = true := by decide
example : jointHonoreeDuty false .modelWorker = false := by decide

/- 原文
第三十八条　市、县（市、区）工会离休、退休人员的待遇，与国家机关工作人员同等对待。
-/

/- 市县级工会离休退休人员待遇。市级与县级工会离休、退休人员按国家机关工作人员同等待遇 -/
inductive UnionLevel where
  | municipal | countyLevel | other
inductive UnionStatus where
  | retiredCadre | retiredStaff | active
inductive TreatmentStandard where
  | governmentStaff
  deriving DecidableEq

def unionTreatment : UnionLevel → UnionStatus → Option TreatmentStandard
  | .municipal, .retiredCadre | .municipal, .retiredStaff
  | .countyLevel, .retiredCadre | .countyLevel, .retiredStaff => some .governmentStaff
  | _, _ => none

theorem covered_union_retirees_receive_equal_treatment :
    unionTreatment .municipal .retiredStaff = some .governmentStaff ∧
    unionTreatment .countyLevel .retiredCadre = some .governmentStaff := by decide

example : unionTreatment .countyLevel .retiredStaff = some .governmentStaff := by decide
example : unionTreatment .municipal .active = none := by decide

end LocalLaw.«河北省».«石家庄市».«石家庄市实施《中华人民共和国工会法》办法».Extra5
