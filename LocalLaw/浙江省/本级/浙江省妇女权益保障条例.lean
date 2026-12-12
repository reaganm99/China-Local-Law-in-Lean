import Std

/- 《浙江省妇女权益保障条例》
浙江省人民代表大会常务委员会 · 索引公布日 2026-07-31，施行日 2026-09-01
https://flk.npc.gov.cn/detail?id=ff8081819ff54a6401a060f8e4584485
-/

namespace LocalLaw.«浙江省».«本级».«浙江省妇女权益保障条例»

/- 原文
第七条　本省建立健全法规政策性别平等评估机制。制定或者修改涉及妇女权益的地方性法规、政府规章和其他规范性文件时，应当听取妇女联合会等妇女组织的意见，充分考虑妇女的特殊权益，必要时开展男女平等评估。
本省建立健全妇女发展状况统计调查制度，完善性别统计监测指标体系，定期开展妇女发展状况和权益保障统计调查、分析，发布有关信息，加强结果运用。
-/

/- 涉及妇女权益的法规政策制修订。制修订所列规范性文件且涉及妇女权益时应征求意见和考虑特殊权益，必要时还应评估。 -/
def genderReviewRequirementsMet
    (draftsOrAmends listedInstrument affectsWomen assessmentNecessary
      heardWomenOrganizations consideredSpecialRights assessed : Bool) : Bool :=
  !(draftsOrAmends && listedInstrument && affectsWomen) ||
    (heardWomenOrganizations && consideredSpecialRights && (!assessmentNecessary || assessed))

theorem missingNecessaryAssessmentFails :
    genderReviewRequirementsMet true true true true true true false = false := by decide

example : genderReviewRequirementsMet true true true false true true false = true := by decide
example : genderReviewRequirementsMet true true true false false true false = false := by decide

/- 原文
第十一条　村（居）民委员会中应当有妇女成员。村（居）民代表会议组成人员中妇女代表应当不少于三分之一。
农村集体经济组织成员代表大会中应当有适当数量的妇女代表。
村（居）民委员会、农村集体经济组织应当组织妇女参与制定或者修改村规民约、居民公约、农村集体经济组织章程以及涉及妇女权益事项的议事协商活动。
-/

/- 村（居）民委员会及代表会议组成。委员会至少有一名妇女成员，代表会议妇女代表数的三倍至少等于组成人员数。 -/
def compositionRequirementsMet (committeeWomen assemblyWomen assemblyTotal : Nat) : Prop :=
  0 < committeeWomen ∧ assemblyTotal ≤ 3 * assemblyWomen

theorem exactThirdMeetsCompositionRequirements (women : Nat) :
    compositionRequirementsMet 1 women (3 * women) :=
  ⟨by decide, Nat.le_refl _⟩

example : compositionRequirementsMet 1 4 11 := by
  unfold compositionRequirementsMet
  decide
example : ¬ compositionRequirementsMet 1 3 10 := by
  unfold compositionRequirementsMet
  decide
example : ¬ compositionRequirementsMet 0 4 11 := by
  unfold compositionRequirementsMet
  decide

end LocalLaw.«浙江省».«本级».«浙江省妇女权益保障条例»
