import Std

/- 《绍兴市“枫桥经验”传承发展条例》
绍兴市人民代表大会常务委员会 · 索引公布日 2022-10-10，施行日 2022-11-01
https://flk.npc.gov.cn/detail?id=ff8081818364d903018419b538f741b5
-/

namespace LocalLaw.«浙江省».«绍兴市».«绍兴市“枫桥经验”传承发展条例»

/- 原文
第五条　市、县（市、区）人民政府应当将"枫桥经验"传承发展纳入国民经济和社会发展规划纲要，完善工作落实机制，建立基层创新激励制度，并将相关经费列入同级财政预算。
乡镇人民政府、街道办事处按照职责做好辖区内"枫桥经验"传承发展工作。
村（居）民委员会协助乡镇人民政府、街道办事处开展"枫桥经验"传承发展工作。
-/

/- 市与县（市、区）人民政府的工作和财政安排。市与县（市、区）人民政府应同时纳入规划纲要、完善落实机制、建立创新激励制度和列入同级预算。 -/
def article5MunicipalCountyMeasures (includedInPlan implementationImproved
    incentivesEstablished fundedInSameLevelBudget : Bool) : Bool :=
  includedInPlan && implementationImproved && incentivesEstablished && fundedInSameLevelBudget

theorem article5_budget_required (fundedInSameLevelBudget : Bool) :
    article5MunicipalCountyMeasures true true true fundedInSameLevelBudget =
      fundedInSameLevelBudget := rfl

example : article5MunicipalCountyMeasures true true true true = true := rfl
example : article5MunicipalCountyMeasures true true true false = false := rfl
example : article5MunicipalCountyMeasures true false true true = false := rfl

/- 原文
第二十条　党校、干部教育培训机构应当将"枫桥经验"纳入主体班次教学计划，组织开展教学活动。
高等学校、中小学校应当组织开展传承发展"枫桥经验"相关活动，赓续优秀传统文化。
-/

/- 教育培训机构和学校的不同义务。党校及干部教育培训机构须纳入主体班次教学计划并组织教学，高校及中小学校须组织相关传承发展活动。 -/
inductive Article20Institution where
  | partySchoolOrCadreTraining
  | higherOrPrimarySecondarySchool

def article20EducationDutiesMet (institution : Article20Institution)
    (inPrimaryClassPlan teachingOrganized relatedActivitiesOrganized : Bool) : Bool :=
  match institution with
  | .partySchoolOrCadreTraining => inPrimaryClassPlan && teachingOrganized
  | .higherOrPrimarySecondarySchool => relatedActivitiesOrganized

theorem article20_primary_class_plan_required
    (inPrimaryClassPlan relatedActivitiesOrganized : Bool) :
    article20EducationDutiesMet .partySchoolOrCadreTraining
      inPrimaryClassPlan true relatedActivitiesOrganized = inPrimaryClassPlan := by
  cases inPrimaryClassPlan <;> rfl

example : article20EducationDutiesMet .higherOrPrimarySecondarySchool false false true = true := rfl
example : article20EducationDutiesMet .partySchoolOrCadreTraining false true true = false := rfl

end LocalLaw.«浙江省».«绍兴市».«绍兴市“枫桥经验”传承发展条例»


/- 《绍兴市“枫桥经验”传承发展条例》
绍兴市人民代表大会常务委员会 · 索引公布日 2022-10-10，施行日 2022-11-01
https://flk.npc.gov.cn/detail?id=ff8081818364d903018419b538f741b5
-/

namespace LocalLaw.«浙江省».«绍兴市».«绍兴市“枫桥经验”传承发展条例».Extra1

/- 原文
第一条　为了传承发展"枫桥经验"，在高质量发展中推进共同富裕和市域现代化，根据有关法律、法规，结合本市实际，制定本条例。
-/

/- 立法目的。传承发展枫桥经验，并在高质量发展中推进共同富裕和市域现代化。 -/
structure FengqiaoObjectives where
  developsFengqiaoExperience : Bool
  highQualityDevelopment : Bool
  advancesCommonProsperity : Bool
  advancesMunicipalModernization : Bool

def meetsStatedObjectives (objectives : FengqiaoObjectives) : Bool :=
  objectives.highQualityDevelopment && objectives.developsFengqiaoExperience &&
    objectives.advancesCommonProsperity && objectives.advancesMunicipalModernization

theorem listedPurposes (objectives : FengqiaoObjectives) :
    meetsStatedObjectives objectives = true →
      objectives.advancesCommonProsperity = true ∧ objectives.advancesMunicipalModernization = true := by
  simp only [meetsStatedObjectives, Bool.and_eq_true]
  intro h
  exact ⟨h.1.2, h.2⟩

example : meetsStatedObjectives ⟨true, true, true, true⟩ = true := by decide
example : meetsStatedObjectives ⟨true, true, false, true⟩ = false := by decide

/- 原文
第二条　本市行政区域内"枫桥经验"传承发展及其相关工作，适用本条例。
-/

/- 地域与事项范围。市域内的传承发展工作或者相关工作适用本条例。 -/
def coveredWork (inCity development related : Bool) : Bool :=
  inCity && (development || related)

theorem outsideCityNotCovered (development related : Bool) : coveredWork false development related = false := by
  rfl

example : coveredWork true false true = true := by decide
example : coveredWork false true true = false := by decide

/- 原文
第三条　本条例所称"枫桥经验"，是指源于二十世纪六十年代初由诸暨枫桥干部群众创造的化解矛盾的工作方法，其内涵是坚持和贯彻党的群众路线，在党的领导下，充分发动群众、组织群众、依靠群众解决群众自己的事情，做到小事不出村、大事不出镇、矛盾不上交。
传承发展"枫桥经验"，应当结合本地历史文化传统、经济社会发展实际，守正创新，与时俱进，坚持和发展新时代"枫桥经验"，践行以人民为中心的发展思想，贯彻全过程人民民主理念，做到系统治理、依法治理、综合治理、源头治理，推进基层社会治理现代化。
-/

/- 地方适应与治理原则。传承发展应结合当地历史文化传统及经济社会实际，并实行系统、依法、综合、源头治理。 -/
def governancePrinciples (localCulture localConditions systemic lawful integrated atSource : Bool) : Bool :=
  localCulture && localConditions && systemic && lawful && integrated && atSource

theorem lawfulGovernanceRequired (culture conditions systemic integrated source : Bool) : governancePrinciples culture conditions systemic false integrated source = false := by
  cases culture <;> cases conditions <;> cases systemic <;> rfl

example : governancePrinciples true true true true true true = true := by decide
example : governancePrinciples true true true false true true = false := by decide

/- 原文
第四条　市、县（市、区）"枫桥经验"传承发展领导机构组织协调、指导推动"枫桥经验"传承发展工作，做好下列工作：
（一）编制规划和制定工作计划，研究"枫桥经验"传承发展重大问题；
（二）组织开展理论研究、文化交流和宣传教育；
（三）组织开展考核评估、品牌建设和表彰奖励工作；
（四）其他"枫桥经验"传承发展相关工作。
"枫桥经验"传承发展领导机构各成员单位按照职责开展相关工作，其办事机构负责日常工作。
-/

/- 工作职责。领导机构负责统筹及所列工作，成员单位按职责落实，办事机构负责日常工作。 -/
inductive FengqiaoRole where
  | leadership | memberUnit | office

inductive FengqiaoWork where
  | coordination | planningAndMajorIssues | researchCultureAndEducation
  | evaluationBrandingAndAwards | otherRelatedWork | dailyOperations

def responsibleForWork (role : FengqiaoRole) (work : FengqiaoWork) (withinDuties : Bool) : Bool :=
  match role, work with
  | .leadership, .coordination | .leadership, .planningAndMajorIssues
  | .leadership, .researchCultureAndEducation | .leadership, .evaluationBrandingAndAwards
  | .leadership, .otherRelatedWork => true
  | .memberUnit, _ => withinDuties
  | .office, .dailyOperations => true
  | _, _ => false

theorem dailyAndAssignedWork (withinDuties : Bool) :
    responsibleForWork .office .dailyOperations withinDuties = true ∧
      responsibleForWork .memberUnit .coordination false = false := by
  exact ⟨rfl, rfl⟩

example : responsibleForWork .leadership .evaluationBrandingAndAwards false = true := by decide
example : responsibleForWork .office .evaluationBrandingAndAwards true = false := by decide

/- 原文
第六条　鼓励、支持、引导公民、法人以及其他组织依法有序参与"枫桥经验"传承发展工作。
-/

/- 社会参与。依法且有序参与的公民、法人和其他组织属于鼓励、支持、引导范围。 -/
def encouragedParticipation (citizen legalPerson otherOrganization lawful orderly : Bool) : Bool :=
  (citizen || legalPerson || otherOrganization) && lawful && orderly

theorem orderlyParticipationRequired (citizen legalPerson otherOrganization lawful : Bool) : encouragedParticipation citizen legalPerson otherOrganization lawful false = false := by
  unfold encouragedParticipation; cases ((citizen || legalPerson || otherOrganization) && lawful) <;> rfl

example : encouragedParticipation false true false true true = true := by decide
example : encouragedParticipation true false false false true = false := by decide

/- 原文
第二十二条　鼓励各类文化团体、文艺工作者、文化场所经营单位开展"枫桥经验"主题文艺作品创作、展演展映等活动。
-/

/- 文化活动。鼓励文化团体、文艺工作者和文化场所经营单位开展枫桥经验主题创作及展演展映等活动。 -/
def encouragedCulture (group artist venue themed relevantActivity : Bool) : Bool :=
  (group || artist || venue) && themed && relevantActivity

theorem themeRequired (group artist venue activity : Bool) : encouragedCulture group artist venue false activity = false := by
  unfold encouragedCulture; cases (group || artist || venue) <;> rfl

example : encouragedCulture false true false true true = true := by decide
example : encouragedCulture true false false false true = false := by decide

/- 原文
第二十四条　每年11月为"枫桥经验"宣传月。
-/

/- 宣传月。每年十一月为枫桥经验宣传月。 -/
def campaignMonth (month : Nat) : Bool :=
  month == 11

theorem campaignMonthExactlyNovember (month : Nat) : campaignMonth month = true ↔ month = 11 := by
  simp [campaignMonth]

example : campaignMonth 11 = true := by decide
example : campaignMonth 10 = false := by decide

end LocalLaw.«浙江省».«绍兴市».«绍兴市“枫桥经验”传承发展条例».Extra1
