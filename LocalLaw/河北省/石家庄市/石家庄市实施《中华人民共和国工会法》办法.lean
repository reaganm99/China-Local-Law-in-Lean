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
