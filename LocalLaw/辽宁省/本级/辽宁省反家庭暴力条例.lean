import Std

/- 《辽宁省反家庭暴力条例》
辽宁省人民代表大会常务委员会 · 索引公布日 2025-11-28，施行日 2026-02-01
https://flk.npc.gov.cn/detail?id=ff8081819aedd63e019b348a78c77c74
-/

namespace LocalLaw.«辽宁省».«本级».«辽宁省反家庭暴力条例»

/- 原文
第三条　反家庭暴力工作遵循预防为主，教育、矫治与惩处相结合的原则。
反家庭暴力工作应当尊重受害人真实意愿，保护当事人隐私。处置涉及家庭暴力案事件的有关部门、组织和人员，对获悉的当事人及证人、举报人等有关人员信息、隐私负有保密义务。
-/

/- 处置工作中的个人信息保密义务。承办部门、组织及个人须对获悉的当事人、证人及举报人等的个人信息和隐私保密。 -/
inductive InformationSubject where
  | party | witness | reporter | otherRelated | unrelated
  deriving DecidableEq

def caseConfidentiality (handlingCase learnedInformation : Bool)
    (subject : InformationSubject) : Bool :=
  match subject with
  | .party | .witness | .reporter | .otherRelated => handlingCase && learnedInformation
  | .unrelated => false

theorem confidentialityCoversAcquiredWitnessInformation (handlingCase learnedInformation : Bool) :
    caseConfidentiality handlingCase learnedInformation .witness = true ↔
      handlingCase = true ∧ learnedInformation = true := by
  simp [caseConfidentiality]

example : caseConfidentiality true true .reporter = true := by decide
example : caseConfidentiality true false .party = false := by decide
example : caseConfidentiality false true .witness = false := by decide
example : caseConfidentiality true true .unrelated = false := by decide

/- 原文
第二十三条　临时庇护场所应当及时接收家庭暴力受害人，并做好下列工作：
（一）提供临时食宿救助，做好安全防护和隐私保护工作；
（二）根据性别、年龄实行分类分区救助，对于无民事行为能力和限制民事行为能力的受害人应当给予适合其年龄、智力、心理的照顾；
（三）协调医疗、法律援助、心理辅导、社会工作服务等机构提供相应服务；
（四）提供法律、法规规定的其他临时救助服务。
-/

/- 临时救助中的照顾安排。无民事行为能力和限制民事行为能力的受助者，应获得适合其年龄、智力和心理的照顾。 -/
inductive CareCapacity where
  | none | limited | full

def meetsTailoredCareRequirement (capacity : CareCapacity)
    (ageAppropriate intellectualFit psychologicalFit : Bool) : Bool :=
  match capacity with
  | .none | .limited => ageAppropriate && intellectualFit && psychologicalFit
  | .full => true

theorem tailoredCareRequiresAllThree (capacity : CareCapacity)
    (covered : capacity = .none ∨ capacity = .limited)
    (ageAppropriate intellectualFit psychologicalFit : Bool) :
    meetsTailoredCareRequirement capacity ageAppropriate intellectualFit psychologicalFit = true ↔
      ageAppropriate = true ∧ intellectualFit = true ∧ psychologicalFit = true := by
  rcases covered with rfl | rfl <;> simp [meetsTailoredCareRequirement, and_assoc]

example : meetsTailoredCareRequirement .limited true true true = true := by decide
example : meetsTailoredCareRequirement .none true true false = false := by decide

end LocalLaw.«辽宁省».«本级».«辽宁省反家庭暴力条例»
