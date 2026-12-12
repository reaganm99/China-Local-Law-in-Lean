import Std

/-
《北京市非物质文化遗产条例》 · 2019年1月20日通过，2019年6月1日起施行
https://flk.npc.gov.cn/detail?id=2c90e5b9692e8253016999f5c2896912
-/

namespace LocalLaw.«北京市».«非物质文化遗产»

/- 原文
第二十条　市、区文化和旅游主管部门应当将经专家评审拟列入本级代表性项目名录的项目予以公示。公示时间不得少于二十日。
公示期间，公民、法人和其他组织可以向文化和旅游主管部门书面提出异议。文化和旅游主管部门经审查认为有必要的，应当组织专家进行复审，并将复审意见予以反馈。
-/

/- 限于经专家评审拟列入本级名录项目的公示。days 是按适用规则计算的公示天数。 -/
def minimumNoticeMet (days : Nat) : Bool :=
  decide (20 ≤ days)

theorem minimumNoticeBoundary :
    minimumNoticeMet 20 = true ∧
      ∀ days, days < 20 → minimumNoticeMet days = false := by
  constructor
  · decide
  · intro days short
    simp [minimumNoticeMet, Nat.not_le.mpr short]

example : minimumNoticeMet 20 = true := by decide
example : minimumNoticeMet 19 = false := by decide

/- 原文
第二十二条　市、区文化和旅游主管部门对代表性项目可以认定代表性传承人。代表性传承人可以是个人或者团体。
代表性传承人应当符合下列条件：
（一）熟练掌握其传承的非物质文化遗产；
（二）在特定领域内具有公认的代表性，并在一定区域内具有较大影响；
（三）积极开展传承活动。
同一个代表性项目有两个以上个人或者团体符合前款规定条件的，可以同时认定为代表性传承人。
-/

/- 项目已为代表性项目，候选人为个人或团体。此处检查第二款条件；
   主管部门是否作出认定，以及能否同时认定多个候选人，另行判断。 -/
def meetsInheritorConditions (proficient recognizedInField influentialInArea active : Bool) : Bool :=
  proficient && recognizedInField && influentialInArea && active

theorem inheritorConditionsRequireAllFacts (p r i a : Bool) :
    meetsInheritorConditions p r i a = true ↔
      p = true ∧ r = true ∧ i = true ∧ a = true := by
  simp [meetsInheritorConditions, and_assoc]

example : meetsInheritorConditions true true true true = true := by decide
example : meetsInheritorConditions true true false true = false := by decide

/- 原文
第二十三条　传承代表性项目的个人或者团体可以向市、区文化和旅游主管部门申请成为代表性传承人；公民、法人和其他组织征得被推荐人书面同意，可以向文化和旅游主管部门推荐代表性传承人。
市、区文化和旅游主管部门参照本条例代表性项目评审的有关规定认定代表性传承人并予以公布。
-/

/- 申请人按条文为个人或团体，推荐人按条文为公民、法人或其他组织；
   两种路径均以向本款对应的主管部门提交为前提。 -/
inductive SubmissionRoute where
  | application (transmitsRepresentativeProject : Bool)
  | recommendation (candidateWrittenConsent : Bool)

def submissionConditionMet : SubmissionRoute → Bool
  | .application transmits => transmits
  | .recommendation consent => consent

theorem recommendationRequiresWrittenConsent (consent : Bool) :
    submissionConditionMet (.recommendation consent) = true ↔ consent = true :=
  Iff.rfl

example : submissionConditionMet (.recommendation true) = true := by decide
example : submissionConditionMet (.recommendation false) = false := by decide
example : submissionConditionMet (.application true) = true := by decide
example : submissionConditionMet (.application false) = false := by decide

end LocalLaw.«北京市».«非物质文化遗产»
