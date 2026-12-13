import Std

/- 《大同市大清河流域生态修复与保护条例》
大同市人民代表大会常务委员会 · 索引公布日 2023-04-04，施行日 2023-05-01
https://flk.npc.gov.cn/detail?id=ff80818188d322d5018963242aa841c1
-/

namespace LocalLaw.«山西省».«大同市».«大同市大清河流域生态修复与保护条例»

/- 原文
第十八条　市、[流域内县人民政府水行政主管部门应当统筹生态用水，优先满足城乡居民生活用水，按照上一级人民政府或者水行政主管部门确定的水量分配方案，实施用水统一调度。]{.mark}
[市、流域内县人民政府应当根据地下水取水量控制指标、地下水水位控制指标和国家相关技术标准，合理确定本行政区域内地下水取水工程布局。]{.mark}
-/

/- 地下水取水工程布局。市、流域内县人民政府确定本行政区域内工程布局时须考虑两项控制指标及国家相关技术标准 -/
def groundwaterLayoutBasis
    (withdrawalTarget waterLevelTarget nationalStandards : Bool) : Prop :=
  withdrawalTarget = true ∧ waterLevelTarget = true ∧ nationalStandards = true

theorem layoutBasisIncludesBothControlTargets (withdrawal level standards : Bool)
    (record : groundwaterLayoutBasis withdrawal level standards) :
    withdrawal = true ∧ level = true :=
  ⟨record.1, record.2.1⟩

example : groundwaterLayoutBasis true true true := by
  unfold groundwaterLayoutBasis
  decide
example : ¬ groundwaterLayoutBasis true false true := by
  unfold groundwaterLayoutBasis
  decide

/- 原文
第十九条　市、流域内县人民政府水行政主管部门应当将矿井水、再生水、集蓄雨水、空中水等非常规水源纳入水资源统一配置。
鼓励工业生产用水、河道生态、景观用水、城市绿化、建筑施工等优先使用非常规水源。
[鼓励将符合标准要求的矿井水、再生水、集蓄雨水、空中水等非常规水源用于河流生态补水。]{.mark}
-/

/- 使用非常规水源开展河流生态补水。鼓励将符合标准要求的非常规水源用于河流生态补水 -/
def eligibleForRiverReplenishmentEncouragement
    (unconventional meetsStandards isRiverReplenishment : Bool) : Bool :=
  unconventional && meetsStandards && isRiverReplenishment

theorem noncompliantSourceOutsideReplenishmentEncouragement
    (unconventional isRiverReplenishment : Bool) :
    eligibleForRiverReplenishmentEncouragement unconventional false isRiverReplenishment =
      false := by
  cases unconventional <;> rfl

example : eligibleForRiverReplenishmentEncouragement true true true = true := rfl
example : eligibleForRiverReplenishmentEncouragement true true false = false := rfl

end LocalLaw.«山西省».«大同市».«大同市大清河流域生态修复与保护条例»
