import Std

/- 《威海市城市国际化促进条例》
威海市人民代表大会常务委员会 · 索引公布日 2021-08-03，施行日 2021-08-03
https://flk.npc.gov.cn/detail?id=ff8081817c26c71c017c2a0a6d0f1175
-/

namespace LocalLaw.«山东省».«威海市».«威海市城市国际化促进条例»

/- 原文
第十四条　市、区（县级市）人民政府应当规划建设或者改造一批国际街区和社区，完善教育、文化、医疗、休闲等配套设施，提供符合国际标准的原生态生活服务环境。
-/

/- 市、区（县级市）政府建设或改造国际街区和社区及完善配套设施的要求。以规划建设或改造及四类列举配套设施为检查项。 -/
def internationalCommunityRequirementsMet
    (plannedNewBuild plannedRenovation education culture medical leisure : Bool) : Bool :=
  (plannedNewBuild || plannedRenovation) && education && culture && medical && leisure

theorem internationalCommunityRequiresMedicalSupport
    (plannedNewBuild plannedRenovation : Bool)
    (h : (plannedNewBuild || plannedRenovation) = true) (medical : Bool) :
    internationalCommunityRequirementsMet plannedNewBuild plannedRenovation
      true true medical true = medical := by
  cases medical <;> simp [internationalCommunityRequirementsMet, h]

example : internationalCommunityRequirementsMet false true true true true true = true := by decide
example : internationalCommunityRequirementsMet true false true true false true = false := by decide

/- 原文
第五十条　建立国际友人奖励制度。对本市经济社会发展和国际交流作出突出贡献的外籍人员，市人民政府可以授予"威海市荣誉市民"称号或者授予"威海友谊奖"。
-/

/- 市人民政府授予两种国际友人奖励的条文授权条件。将外籍身份、对本市经济社会发展和国际交流的突出贡献及所选奖励纳入授权检查。 -/
inductive InternationalAward where
  | honoraryCitizen
  | friendshipAward
  | other

def internationalAwardAuthorized
    (foreignNational socialEconomicContribution exchangeContribution : Bool)
    (award : InternationalAward) : Bool :=
  match award with
  | .honoraryCitizen | .friendshipAward =>
    foreignNational && socialEconomicContribution && exchangeContribution
  | .other => false

theorem listedInternationalAwardRequiresForeignStatus
    (foreignNational : Bool) (award : InternationalAward)
    (h : award = .honoraryCitizen ∨ award = .friendshipAward) :
    internationalAwardAuthorized foreignNational true true award = foreignNational := by
  rcases h with h | h <;> subst award <;> cases foreignNational <;> decide

example : internationalAwardAuthorized true true true .honoraryCitizen = true := by decide
example : internationalAwardAuthorized true true false .friendshipAward = false := by decide
example : internationalAwardAuthorized true true true .other = false := by decide

end LocalLaw.«山东省».«威海市».«威海市城市国际化促进条例»
