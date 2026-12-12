import Std

/- 《浙江省乡村振兴促进条例》
浙江省人民代表大会常务委员会 · 索引公布日 2021-07-30，施行日 2021-09-01
https://flk.npc.gov.cn/detail?id=ff8081817b14a0ad017b1a6383b80ff5
-/

namespace LocalLaw.«浙江省».«本级».«浙江省乡村振兴促进条例»

/- 原文
第五十五条　县（市、区）人民政府通过土地整治，将农村建设用地垦造为农用地后腾出的建设用地指标，应当按照国家和省有关规定优先用于土地整治项目所在村的产业、公共服务设施和村民住宅用地；节余的建设用地指标调剂取得的收益，应当按照国家和省有关规定全部用于土地整治涉及的村民住宅改建和基础设施、公共服务设施建设以及耕地地力培育、整治后耕地的后续管理维护等支出。
-/

/- 第二句。节余建设用地指标调剂所得收益，按国家和省有关规定全部用在条文列举的支出等范围内。 -/
inductive ConsolidationExpense where
  | affectedVillagerHousingReconstruction
  | affectedInfrastructureConstruction
  | affectedPublicServiceFacilityConstruction
  | cultivatedLandFertilityImprovement
  | subsequentCultivatedLandMaintenance
  | otherAuthorized
  | unrelated

def allowedConsolidationExpense : ConsolidationExpense → Bool
  | .unrelated => false
  | _ => true

def transferredQuotaProceedsComply
    (total : Nat) (outlays : List (ConsolidationExpense × Nat)) : Prop :=
  (outlays.map Prod.snd).sum = total ∧
    ∀ entry ∈ outlays, allowedConsolidationExpense entry.1 = true

theorem eligibleUseOfTransferredQuotaProceeds
    (h : transferredQuotaProceedsComply total outlays) (entry : ConsolidationExpense × Nat)
    (included : entry ∈ outlays) : allowedConsolidationExpense entry.1 = true :=
  h.2 entry included

example : transferredQuotaProceedsComply 10
    [(.affectedVillagerHousingReconstruction, 4), (.subsequentCultivatedLandMaintenance, 6)] := by
  constructor
  · rfl
  · intro entry included
    simp at included
    rcases included with rfl | rfl <;> rfl

example : ¬ transferredQuotaProceedsComply 10 [(.unrelated, 10)] := by
  intro h
  have incompatible := h.2 (.unrelated, 10) (by simp)
  contradiction

example : ¬ transferredQuotaProceedsComply 10 [(.cultivatedLandFertilityImprovement, 9)] :=
  fun h => (by decide : (9 : Nat) ≠ 10) h.1

/- 原文
第五十六条　在符合国土空间规划和用途管制的前提下，农村集体经济组织经法定程序可以将废弃的集体公益性建设用地、依法收回的闲置宅基地转变为集体经营性建设用地，并通过公开、公平、公正方式出让、出租。
-/

/- 用地转换和后续出让、出租。农村集体经济组织须满足国土空间规划、用途管制和法定程序，方可将列举的土地转换为集体经营性建设用地。后续出让、出租须公开、公平、公正。 -/
inductive RuralConversionLand where
  | abandonedCollectivePublicWelfareLand
  | lawfullyRecoveredIdleHomestead
  | other

def eligibleConversionLand : RuralConversionLand → Bool
  | .other => false
  | _ => true

def eligibleRuralConversion (land : RuralConversionLand)
    (planCompliant useControlCompliant statutoryProcedure : Bool) : Bool :=
  eligibleConversionLand land && planCompliant && useControlCompliant && statutoryProcedure

def eligibleRuralDisposition (conversionAllowed openProcess fairProcess impartialProcess : Bool) :
    Bool :=
  conversionAllowed && openProcess && fairProcess && impartialProcess

theorem dispositionRequiresEligibleConversion
    (h : eligibleRuralDisposition
      (eligibleRuralConversion land plan useControl procedure) openProcess fair impartial = true) :
    eligibleRuralConversion land plan useControl procedure = true ∧
      openProcess = true ∧ fair = true ∧ impartial = true := by
  simpa [eligibleRuralDisposition, Bool.and_eq_true, and_assoc] using h

example : eligibleRuralDisposition (eligibleRuralConversion
    .lawfullyRecoveredIdleHomestead true true true) true true true = true := by decide
example : eligibleRuralDisposition (eligibleRuralConversion
    .abandonedCollectivePublicWelfareLand true false true) true true true = false := by decide
example : eligibleRuralDisposition (eligibleRuralConversion
    .abandonedCollectivePublicWelfareLand true true true) true false true = false := by decide

end LocalLaw.«浙江省».«本级».«浙江省乡村振兴促进条例»
