import Std

/- 《江苏省人民调解条例》
江苏省人民代表大会常务委员会 · 索引公布日 2015-07-31
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127c3ed8004d6
-/

namespace LocalLaw.«江苏省».«本级».«江苏省人民调解条例»

/- 原文
第十八条　人民调解员应当由成年公民担任，并具备下列条件：
（一）遵守法律、法规和政策；
（二）品行端正，办事公道；
（三）有群众威信，热心人民调解工作；
（四）有一定的法律知识、政策水平和调解能力。
担任专业性、行业性人民调解委员会的人民调解员应当具备相关专业知识或者经历。
-/

/- 人民调解员资格。成年公民须具备四项基本条件，专业性、行业性调解员还须具有相关专业知识或经历。 -/
def MediatorEligible (adultCitizen lawAbiding uprightAndFair respectedAndWilling
    legalPolicyAndMediationCompetence specialist relatedKnowledge relatedExperience : Bool) : Prop :=
  adultCitizen = true ∧ lawAbiding = true ∧ uprightAndFair = true ∧
    respectedAndWilling = true ∧ legalPolicyAndMediationCompetence = true ∧
    (specialist = true → relatedKnowledge = true ∨ relatedExperience = true)

theorem specialist_ineligible_without_knowledge_or_experience :
    ¬ MediatorEligible true true true true true true false false := by
  unfold MediatorEligible
  decide

example : MediatorEligible true true true true true true false true := by
  unfold MediatorEligible
  decide

example : ¬ MediatorEligible false true true true true false true true := by
  unfold MediatorEligible
  decide

/- 原文
第三十一条　经调解解决的纠纷，人民调解委员会应当制作人民调解协议书。
无履行义务或者义务已即时履行的纠纷，可以不制作人民调解协议书，由人民调解员将协议内容等调解情况记录在案。但当事人要求制作人民调解协议书的应当制作。
-/

/- 人民调解协议书制作。经调解解决的纠纷原则上应制作协议书，无履行义务或已即时履行时可记录在案，但当事人要求制作时仍须制作。 -/
def WrittenAgreementRequired (resolved noDuty performedImmediately requested : Bool) : Prop :=
  resolved = true ∧ (requested = true ∨ (noDuty = false ∧ performedImmediately = false))

theorem request_overrides_immediate_performance (noDuty : Bool) :
    WrittenAgreementRequired true noDuty true true := by
  exact ⟨rfl, Or.inl rfl⟩

example : WrittenAgreementRequired true false false false := by
  unfold WrittenAgreementRequired
  decide

example : ¬ WrittenAgreementRequired true false true false := by
  unfold WrittenAgreementRequired
  decide

end LocalLaw.«江苏省».«本级».«江苏省人民调解条例»
