import Std

/- 《濮阳市不可降解塑料制品管理条例》
濮阳市人民代表大会常务委员会 · 索引公布日 2026-08-15，施行日 2026-08-15
https://flk.npc.gov.cn/detail?id=ff8081819ff541ea01a08e366a737168
-/

namespace LocalLaw.«河南省».«濮阳市».«濮阳市不可降解塑料制品管理条例»

/- 原文
第三条　禁止、限制不可降解一次性塑料制品工作遵循源头管控、综合治理、多元参与、有序推进的原则。
-/

/- 源头管控与综合治理原则。禁止、限制相关塑料制品的工作遵循源头管控及综合治理原则。 -/
def plasticControlPrinciples (sourceControlled comprehensivelyManaged : Bool) : Bool :=
  sourceControlled && comprehensivelyManaged

theorem plasticControlPrinciplesRequiresBoth (sourceControlled comprehensivelyManaged : Bool) :
    plasticControlPrinciples sourceControlled comprehensivelyManaged = true ↔ sourceControlled = true ∧ comprehensivelyManaged = true := by
  cases sourceControlled <;> cases comprehensivelyManaged <;> decide

example : plasticControlPrinciples true true = true := by decide
example : plasticControlPrinciples true false = false := by decide

/- 原文
第八条　商场、超市、药店、书店、集贸市场等场所以及餐饮、旅游、住宿、快递等行业应当按照禁限目录的规定，依法禁止、限制销售、使用不可降解一次性塑料制品。
-/

/- 禁限目录所覆盖的销售及使用行为。所列场所和行业依法按禁限目录禁止或限制销售、使用相关制品。 -/
def directoryControlledConduct (coveredSale coveredUse : Bool) : Bool :=
  coveredSale || coveredUse

theorem directoryControlledConductIffEither (coveredSale coveredUse : Bool) :
    directoryControlledConduct coveredSale coveredUse = true ↔ coveredSale = true ∨ coveredUse = true := by
  cases coveredSale <;> cases coveredUse <;> decide

example : directoryControlledConduct false true = true := by decide
example : directoryControlledConduct false false = false := by decide

/- 原文
第十三条　鼓励全生物降解塑料制品生产企业向符合条件的认证机构申请全生物降解塑料产品认证。
企业应当在其生产的全生物降解塑料制品显著位置印制全生物降解塑料标识。
-/

/- 企业制品标识的内容及位置。企业须在其生产的全生物降解塑料制品显著位置印制全生物降解塑料标识。 -/
def plasticMarkingRequirements (correctMarkPrinted markPlacedProminently : Bool) : Bool :=
  correctMarkPrinted && markPlacedProminently

theorem plasticMarkingRequirementsRequiresBoth (correctMarkPrinted markPlacedProminently : Bool) :
    plasticMarkingRequirements correctMarkPrinted markPlacedProminently = true ↔ correctMarkPrinted = true ∧ markPlacedProminently = true := by
  cases correctMarkPrinted <;> cases markPlacedProminently <;> decide

example : plasticMarkingRequirements true true = true := by decide
example : plasticMarkingRequirements true false = false := by decide

end LocalLaw.«河南省».«濮阳市».«濮阳市不可降解塑料制品管理条例»
