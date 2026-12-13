import Std

/- 《山西省中医药条例》
山西省人民代表大会常务委员会 · 索引公布日 2022-05-27，施行日 2022-08-01
https://flk.npc.gov.cn/detail?id=ff80818182fddda501830d19fd831732
-/

namespace LocalLaw.«山西省».«本级».«山西省中医药条例»

/- 原文
第九条　对在中医药事业中做出突出贡献的组织和个人，按照国家和本省有关规定给予表彰、奖励。
-/

/- 表彰奖励适用对象。依据国家和本省有关规定，对在中医药事业中做出突出贡献的组织和个人给予表彰、奖励。 -/
inductive AwardApplicant where
  | organization
  | individual
  | other

def qualifiesForContributionAward (applicant : AwardApplicant)
    (outstandingContribution meetsApplicableRules : Bool) : Bool :=
  match applicant with
  | .organization | .individual => outstandingContribution && meetsApplicableRules
  | .other => false

theorem outstandingContributionAwards :
    qualifiesForContributionAward .organization true true = true ∧
    qualifiesForContributionAward .individual true true = true :=
  ⟨rfl, rfl⟩

example : qualifiesForContributionAward .individual true true = true := rfl
example : qualifiesForContributionAward .organization false true = false := rfl
example : qualifiesForContributionAward .individual true false = false := rfl

/- 原文
第三十二条　省、设区的市人民政府应当设立中医药科技专项，由同级人民政府中医药主管部门统筹实施。
省人民政府科技主管部门应当会同中医药主管部门，完善中医药创新激励政策，促进中医药理论创新和科研成果转化。
-/

/- 第一款科技专项行政职责。省和设区的市人民政府设立中医药科技专项，由同级中医药主管部门统筹实施。 -/
inductive ProjectGovernmentLevel where
  | province
  | cityWithDistricts
  | county
  deriving DecidableEq

def mustEstablishSpecialProject : ProjectGovernmentLevel → Bool
  | .province | .cityWithDistricts => true
  | .county => false

def meetsProjectAssignment (government department : ProjectGovernmentLevel)
    (projectEstablished departmentCoordinates : Bool) : Bool :=
  mustEstablishSpecialProject government && decide (government = department) &&
    projectEstablished && departmentCoordinates

theorem sameLevelProjectCoordination (government department : ProjectGovernmentLevel)
    (established coordinates : Bool)
    (h : meetsProjectAssignment government department established coordinates = true) :
    government = department := by
  simp [meetsProjectAssignment] at h
  exact h.1.1.2

example : meetsProjectAssignment .cityWithDistricts .cityWithDistricts true true = true := by decide
example : meetsProjectAssignment .province .cityWithDistricts true true = false := by decide

end LocalLaw.«山西省».«本级».«山西省中医药条例»
