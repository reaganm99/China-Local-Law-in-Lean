import Std

/- 《辽宁省禁毒条例》
辽宁省人民代表大会常务委员会 · 索引公布日 2025-11-28，施行日 2026-02-01
https://flk.npc.gov.cn/detail?id=ff8081819aedd63e019b34c496217f81
-/

namespace LocalLaw.«辽宁省».«本级».«辽宁省禁毒条例»

/- 原文
第三条　禁毒工作坚持预防为主、综合治理，禁种、禁制、禁贩、禁吸并举的方针，实行党委领导、政府负责、部门协同、社会共治、公众参与的工作机制，不断完善毒品治理体系。
省、市、县（含县级市、区，下同）人民政府根据禁毒工作的需要，按照国家有关规定，可以设立禁毒委员会，负责组织、协调、指导本行政区域内的禁毒工作。
-/

/- 第二款，委员会设立。省、市、县人民政府根据工作需要并按照国家有关规定，可以设立委员会。 -/
inductive GovernmentLevel where
  | province | city | county | other
  deriving DecidableEq

def mayEstablishCommittee (level : GovernmentLevel)
    (workRequiresIt followsNationalRules : Bool) : Bool :=
  (level != .other) && workRequiresIt && followsNationalRules

theorem eligibleGovernmentMayEstablishCommittee
    (level : GovernmentLevel) (eligible : level ≠ .other) :
    mayEstablishCommittee level true true = true := by
  cases level <;> simp_all [mayEstablishCommittee]

example : mayEstablishCommittee .county true true = true := by decide
example : mayEstablishCommittee .province true false = false := by decide
example : mayEstablishCommittee .other true true = false := by decide

/- 原文
第三十三条　戒毒人员在入学、就业、享受社会保障等方面不受歧视。
戒毒人员戒毒的个人信息依法予以保密，除法律、行政法规另有规定外，不得公开或者向单位、个人提供。
各级人民政府及有关部门应当加强对戒毒人员的就业指导，提供就业信息，拓宽就业渠道，鼓励和扶持戒毒人员自谋职业、自主创业，帮助其回归社会。
-/

/- 第二款，个人信息保密例外。除法律、行政法规另有规定外，受保护的个人信息不得公开或向单位、个人提供。 -/
inductive Disclosure where
  | publication | toOrganization | toIndividual | other

def disclosureProhibited (action : Disclosure)
    (lawProvidesOtherwise administrativeRegulationProvidesOtherwise : Bool) : Bool :=
  match action with
  | .publication | .toOrganization | .toIndividual =>
      !(lawProvidesOtherwise || administrativeRegulationProvidesOtherwise)
  | .other => false

theorem defaultPersonalInformationConfidentiality :
    disclosureProhibited .publication false false = true ∧
    disclosureProhibited .toOrganization false false = true ∧
    disclosureProhibited .toIndividual false false = true := by decide

example : disclosureProhibited .toOrganization false false = true := by decide
example : disclosureProhibited .toIndividual false true = false := by decide
example : disclosureProhibited .publication true false = false := by decide

end LocalLaw.«辽宁省».«本级».«辽宁省禁毒条例»
