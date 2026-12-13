import Std

/- 《山西省粮食安全保障条例》
山西省人民代表大会常务委员会 · 索引公布日 2025-07-30，施行日 2025-10-01
https://flk.npc.gov.cn/detail?id=ff80818199614c1a01997aae628445b5
-/

namespace LocalLaw.«山西省».«本级».«山西省粮食安全保障条例»

/- 原文
第四条　县级以上人民政府承担保障粮食安全的具体责任，将粮食安全保障纳入国民经济和社会发展规划，建立健全粮食安全保障投入机制，加强科技创新能力和信息化建设，将粮食安全保障工作所需经费列入同级财政预算；建立健全粮食安全保障协调机制，研究解决粮食安全保障工作的重大问题。
乡镇人民政府、街道办事处按照职责做好保护耕地、促进粮食生产、应急供应等粮食安全保障相关工作。
-/

/- 县级以上粮食安全保障的规划及经费。县级以上人民政府须将粮食安全保障纳入发展规划，并将工作所需经费列入同级财政预算 -/
def satisfiesGrainPlanningAndBudget
    (countyOrAbove includedInDevelopmentPlan includedInSameLevelBudget : Bool) : Prop :=
  countyOrAbove = true →
    includedInDevelopmentPlan = true ∧ includedInSameLevelBudget = true

theorem countyAndAboveRequiresSameLevelBudget {planning budget : Bool}
    (h : satisfiesGrainPlanningAndBudget true planning budget) : budget = true :=
  (h rfl).2

example : satisfiesGrainPlanningAndBudget true true true := fun _ => ⟨rfl, rfl⟩
example : ¬ satisfiesGrainPlanningAndBudget true true false := by
  intro h
  cases countyAndAboveRequiresSameLevelBudget h

/- 原文
第十六条　政府粮食储备以省级粮食储备为主，设区的市级、县级粮食储备为辅，分级负责、分级储备、分级管理。
-/

/- 政府粮食储备层级与分级责任。以省级储备为主、设区的市级和县级为辅，三个储备层级实行分级负责、分级储备和分级管理 -/
inductive ReserveTier
  | provincial | cityWithDistricts | county
  deriving DecidableEq

def satisfiesReserveOrganization (primary : ReserveTier) (auxiliary : ReserveTier → Prop)
    (tieredResponsibility tieredStorage tieredAdministration : Bool) : Prop :=
  primary = .provincial ∧ auxiliary .cityWithDistricts ∧ auxiliary .county ∧
    tieredResponsibility = true ∧ tieredStorage = true ∧ tieredAdministration = true

theorem tieredAdministrationRequired {primary : ReserveTier} {auxiliary : ReserveTier → Prop}
    {responsibility storage administration : Bool}
    (h : satisfiesReserveOrganization primary auxiliary responsibility storage administration) :
    administration = true := h.2.2.2.2.2

example : satisfiesReserveOrganization .provincial (· ≠ .provincial) true true true := by
  unfold satisfiesReserveOrganization
  decide
example : ¬ satisfiesReserveOrganization .provincial (· ≠ .provincial) true true false := by
  intro h
  cases tieredAdministrationRequired h

end LocalLaw.«山西省».«本级».«山西省粮食安全保障条例»
