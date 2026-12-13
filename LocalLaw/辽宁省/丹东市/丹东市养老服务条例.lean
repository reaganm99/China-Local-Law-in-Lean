import Std

/- 《丹东市养老服务条例》
丹东市人民代表大会常务委员会 · 索引公布日 2025-04-14，施行日 2025-06-01
https://flk.npc.gov.cn/detail?id=ff808181968021090196b49348cf322c
-/

namespace LocalLaw.«辽宁省».«丹东市».«丹东市养老服务条例»

/- 原文
第二十八条　政府投资设立的养老机构应当坚持公益属性，充分发挥兜底保障作用，优先为经济困难的失能、高龄、计划生育特殊家庭等老年人提供无偿或者低收费托养服务，剩余床位可以向社会开放，收益用于支持兜底保障对象的养老服务。
-/

/- 向社会开放的床位。政府投资设立的养老机构可以向社会开放剩余床位 -/
def publicOpeningUnderArt28 (governmentEstablished : Bool) (spareBeds : Nat) : Bool :=
  governmentEstablished && decide (0 < spareBeds)

theorem noOpeningWithoutSpareBeds (governmentEstablished : Bool) :
    publicOpeningUnderArt28 governmentEstablished 0 = false := by
  simp [publicOpeningUnderArt28]

example : publicOpeningUnderArt28 true 1 = true := by decide
example : publicOpeningUnderArt28 true 0 = false := by decide
example : publicOpeningUnderArt28 false 2 = false := by decide

/- 原文
第五十六条　高等学校和职业技术学校（含技工院校）毕业生，进入养老服务机构从事养老服务工作的，达到一定年限，按照有关规定给予入职补助。
-/

/- 入职补助的明示条件。按规定确认毕业院校类型、实际养老服务工作和年限，并保留有关规定的适用条件 -/
def meetsEntrySubsidyConditions (higherSchool vocationalSchool worksInElderCare
    meetsApplicableRules : Bool) (tenure requiredTenure : Nat) : Bool :=
  (higherSchool || vocationalSchool) && worksInElderCare &&
    decide (requiredTenure ≤ tenure) && meetsApplicableRules

theorem noSubsidyBeforeRequiredTenure (higherSchool vocationalSchool worksInElderCare
    meetsApplicableRules : Bool) (tenure requiredTenure : Nat)
    (h : tenure < requiredTenure) :
    meetsEntrySubsidyConditions higherSchool vocationalSchool worksInElderCare
      meetsApplicableRules tenure requiredTenure = false := by
  simp [meetsEntrySubsidyConditions, Nat.not_le.mpr h]

example : meetsEntrySubsidyConditions false true true true 3 3 = true := by decide
example : meetsEntrySubsidyConditions true false true true 2 3 = false := by decide
example : meetsEntrySubsidyConditions true false false true 4 3 = false := by decide

end LocalLaw.«辽宁省».«丹东市».«丹东市养老服务条例»


/- 《丹东市养老服务条例》
丹东市人民代表大会常务委员会 · 索引公布日 2025-04-14，施行日 2025-06-01
https://flk.npc.gov.cn/detail?id=ff808181968021090196b49348cf322c
-/

namespace LocalLaw.«辽宁省».«丹东市».«丹东市养老服务条例».Extra60

/- 原文
第六十条　养老机构内设医疗机构的医师、护士、康复技师等卫生专业技术人员，在执业资格、注册考核、专业技术职务评定等方面，执行与医疗机构同类专业技术人员相同的政策。
-/

/- 内设医疗机构专业人员政策。养老机构内设医疗机构的卫生专业技术人员按医疗机构同类人员政策执行。 -/
inductive ProfessionalPolicyMatter where
  | practiceQualification | registrationAssessment | positionEvaluation | similarProfessionalMatter | unrelated
  deriving DecidableEq
def eldercareSameProfessionalPolicy (embeddedMedicalUnit healthProfessional : Bool)
    (matter : ProfessionalPolicyMatter) : Bool :=
  embeddedMedicalUnit && healthProfessional && (matter != .unrelated)
theorem eldercareSameProfessionalPolicyIff (embeddedMedicalUnit healthProfessional : Bool) :
    eldercareSameProfessionalPolicy embeddedMedicalUnit healthProfessional .registrationAssessment = true ↔
    embeddedMedicalUnit = true ∧ healthProfessional = true := by
  simp [eldercareSameProfessionalPolicy, Bool.and_eq_true]
example : eldercareSameProfessionalPolicy true true .practiceQualification = true := by decide
example : eldercareSameProfessionalPolicy true false .positionEvaluation = false := by decide

end LocalLaw.«辽宁省».«丹东市».«丹东市养老服务条例».Extra60
