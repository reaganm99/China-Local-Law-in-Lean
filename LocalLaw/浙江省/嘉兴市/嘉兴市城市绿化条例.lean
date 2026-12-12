import Std

/- 《嘉兴市城市绿化条例》
嘉兴市人民代表大会常务委员会 · 索引公布日 2022-12-05，施行日 2023-03-01
https://flk.npc.gov.cn/detail?id=ff808181844232f7018575b157775b16
-/

namespace LocalLaw.«浙江省».«嘉兴市».«嘉兴市城市绿化条例»

/- 原文
第八条　实行永久性绿地保护制度。
具有重要自然生态功能的绿地和历史文化价值的园林等，应当确定为永久性绿地。
市、县（市、区）应当设立永久性绿地，永久性绿地由建设主管部门会同有关部门确定，报同级人民政府批准后公布。
永久性绿地应当严格保护，不得占用和改变，国家批准的重大工程建设以及法律、行政法规规定的情形除外。
-/

/- 第四款。永久性绿地不得占用、改变，国家批准的重大工程建设及法律、行政法规规定的情形除外。 -/
def Article8Exception
    (nationallyApprovedMajorProject statutoryCircumstance administrativeRegulationCircumstance :
      Prop) : Prop :=
  nationallyApprovedMajorProject ∨ statutoryCircumstance ∨ administrativeRegulationCircumstance

def Article8ProhibitsOccupationOrAlteration
    (permanentGreenSpace nationallyApprovedMajorProject statutoryCircumstance
      administrativeRegulationCircumstance : Prop) : Prop :=
  permanentGreenSpace ∧
    ¬ Article8Exception nationallyApprovedMajorProject statutoryCircumstance
      administrativeRegulationCircumstance

theorem permanentGreenSpace_protectedWithoutException
    {permanentGreenSpace majorProject statute regulation : Prop}
    (permanent : permanentGreenSpace)
    (noProject : ¬ majorProject) (noStatute : ¬ statute) (noRegulation : ¬ regulation) :
    Article8ProhibitsOccupationOrAlteration permanentGreenSpace majorProject statute regulation :=
  ⟨permanent, fun exception =>
    exception.elim noProject (fun legalBasis => legalBasis.elim noStatute noRegulation)⟩

example : Article8ProhibitsOccupationOrAlteration True False False False :=
  permanentGreenSpace_protectedWithoutException trivial id id id

example : ¬ Article8ProhibitsOccupationOrAlteration True False False True :=
  fun prohibition => prohibition.2 (Or.inr (Or.inr trivial))

/- 原文
第十条　禁止擅自迁移、砍伐树木。
有下列情形之一，修剪无法消除影响的，经建设主管部门同意，可以迁移树木；无迁移价值的，经建设主管部门同意，可以砍伐树木：
（一）影响城市建设的；
（二）威胁公共安全、居住安全的；
（三）严重影响建筑物通风、采光的。
迁移树木应当在适宜树木生长的季节按照迁移技术规程进行。
-/

/- 第二款。有列举情形之一、修剪无法消除影响且建设主管部门同意的，可迁移树木，无迁移价值的可砍伐。 -/
def TreeInterventionGround
    (affectsConstruction threatensPublicOrResidentialSafety seriouslyAffectsVentilationOrDaylight :
      Prop) : Prop :=
  affectsConstruction ∨ threatensPublicOrResidentialSafety ∨ seriouslyAffectsVentilationOrDaylight

def Article10MayRelocate (listedGround pruningInsufficient authorityConsent : Prop) : Prop :=
  listedGround ∧ pruningInsufficient ∧ authorityConsent

def Article10MayFell
    (listedGround pruningInsufficient authorityConsent lacksRelocationValue : Prop) : Prop :=
  Article10MayRelocate listedGround pruningInsufficient authorityConsent ∧ lacksRelocationValue

theorem mayFell_iff_conditions (listedGround pruningInsufficient authorityConsent lacksRelocationValue :
    Prop) :
    Article10MayFell listedGround pruningInsufficient authorityConsent lacksRelocationValue ↔
      listedGround ∧ pruningInsufficient ∧ authorityConsent ∧ lacksRelocationValue := by
  constructor
  · rintro ⟨⟨ground, insufficient, consent⟩, noValue⟩
    exact ⟨ground, insufficient, consent, noValue⟩
  · rintro ⟨ground, insufficient, consent, noValue⟩
    exact ⟨⟨ground, insufficient, consent⟩, noValue⟩

example : Article10MayFell (TreeInterventionGround False True False) True True True :=
  ⟨⟨Or.inr (Or.inl trivial), trivial, trivial⟩, trivial⟩

example : ¬ Article10MayFell (TreeInterventionGround False True False) True True False :=
  fun permission => permission.2

end LocalLaw.«浙江省».«嘉兴市».«嘉兴市城市绿化条例»
