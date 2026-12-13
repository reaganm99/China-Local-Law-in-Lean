import Std

/- 各输入均指同一事件、同一当事人的经核实事实。否定条件须有明确事实，信息不足时不适用。
   仅判断定义前注释所列的分支。未命中不推出其他途径也不适用。 -/
namespace LocalLaw.Supplement

/- 《贵州省农作物种子条例》
https://flk.npc.gov.cn/detail?id=ff808181927f0e7b0192b329dd15761e
原文节选
第六十九条（节选）　本条例所称转基因农作物种子，是指利用基因工程技术改变基因组构成并用于农业生产的种子。
分项核对（转基因农作物种子定义）
-/
-- 只译本条定义中种子、基因组构成经基因工程改变和农业用途三个条件，事实均由外部确认。
def appliesTo_b2202d0dd9e2_69 (seed genomeChangedByGeneticEngineering agriculturalUse : Bool) : Bool :=
  seed && (genomeChangedByGeneticEngineering && agriculturalUse)
theorem rule_b2202d0dd9e2_69 (seed genomeChangedByGeneticEngineering agriculturalUse : Bool) :
    appliesTo_b2202d0dd9e2_69 seed genomeChangedByGeneticEngineering agriculturalUse = true ↔ seed = true ∧ (genomeChangedByGeneticEngineering = true ∧ agriculturalUse = true) := by
  simp [appliesTo_b2202d0dd9e2_69]
example : appliesTo_b2202d0dd9e2_69 true true true = true := by decide
example : appliesTo_b2202d0dd9e2_69 true true false = false := by decide
example : appliesTo_b2202d0dd9e2_69 true false true = false := by decide
example : appliesTo_b2202d0dd9e2_69 true false false = false := by decide
example : appliesTo_b2202d0dd9e2_69 false true true = false := by decide
example : appliesTo_b2202d0dd9e2_69 false true false = false := by decide

end LocalLaw.Supplement
