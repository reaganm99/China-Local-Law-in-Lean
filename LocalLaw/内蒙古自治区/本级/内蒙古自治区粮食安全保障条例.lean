import Std

/- 《内蒙古自治区粮食安全保障条例》
内蒙古自治区人民代表大会常务委员会 · 索引公布日 2025-11-27，施行日 2026-01-01
https://flk.npc.gov.cn/detail?id=ff8081819aedd63e019b35a6d5850e24
-/

namespace LocalLaw.«内蒙古自治区».«本级».«内蒙古自治区粮食安全保障条例»

/- 原文
第八条　自治区实施国土空间规划下的国土空间用途管制，统筹布局农业、生态、城镇等功能空间，划定落实耕地和永久基本农田保护红线、生态保护红线和城镇开发边界，严格保护耕地。
旗县级以上人民政府应当确保本行政区域内耕地和永久基本农田总量不减少、质量有提高。
旗县级以上人民政府应当落实耕地保护补偿制度，调动耕地保护责任主体保护耕地的积极性。
-/

/- 耕地和永久基本农田的总量和质量保障。以同口径前后总量和质量指标比较，分别检验耕地及永久基本农田的总量不减少、质量有提高。 -/
def landTargetsMet (cultivatedBefore cultivatedAfter basicBefore basicAfter : Nat)
    (cultivatedQualityBefore cultivatedQualityAfter basicQualityBefore basicQualityAfter : Nat) : Prop :=
  cultivatedBefore ≤ cultivatedAfter ∧ basicBefore ≤ basicAfter ∧
    cultivatedQualityBefore < cultivatedQualityAfter ∧ basicQualityBefore < basicQualityAfter

theorem unchangedCultivatedAreaConditions
    (cultivated basicBefore basicAfter cqBefore cqAfter bqBefore bqAfter : Nat) :
    landTargetsMet cultivated cultivated basicBefore basicAfter cqBefore cqAfter bqBefore bqAfter ↔
      basicBefore ≤ basicAfter ∧ cqBefore < cqAfter ∧ bqBefore < bqAfter := by
  simp [landTargetsMet]

example : landTargetsMet 10 10 5 5 1 2 2 3 := by
  unfold landTargetsMet
  decide
example : ¬ landTargetsMet 10 10 5 5 1 2 2 2 := by
  unfold landTargetsMet
  decide

/- 原文
第三十三条　运输粮食应当严格执行国家粮食运输的技术规范，减少粮食运输损耗。不得使用被污染的运输工具或者包装材料运输粮食，不得与有毒有害物质混装运输。
-/

/- 运输粮食的两类明列禁止条件。被污染的运输工具、被污染的包装材料以及与有毒有害物质混装，分别触发条文中的运输禁止。 -/
def transportProhibited (vehicleContaminated packagingContaminated mixedWithHazards : Bool) :
    Bool :=
  vehicleContaminated || packagingContaminated || mixedWithHazards

theorem cleanVehicleStillRestricted (packagingContaminated mixedWithHazards : Bool) :
    transportProhibited false packagingContaminated mixedWithHazards = true ↔
      packagingContaminated = true ∨ mixedWithHazards = true := by
  simp [transportProhibited]

example : transportProhibited false false true = true := rfl
example : transportProhibited false false false = false := rfl

end LocalLaw.«内蒙古自治区».«本级».«内蒙古自治区粮食安全保障条例»
