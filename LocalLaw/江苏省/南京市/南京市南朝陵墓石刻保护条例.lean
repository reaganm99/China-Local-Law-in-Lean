import Std

/- 《南京市南朝陵墓石刻保护条例》
南京市人民代表大会常务委员会 · 索引公布日 2025-12-09，施行日 2026-03-01
https://flk.npc.gov.cn/detail?id=ff8081819b697220019b72195d92540f
-/

namespace LocalLaw.«江苏省».«南京市».«南京市南朝陵墓石刻保护条例»

/- 原文
第五条　市文化遗产保护传承工作协调机构统筹协调南朝陵墓石刻保护跨部门重大事项，研究解决保护工作中的重要问题。
南朝陵墓石刻保护工作中专业性较强的事项，应当经过专家咨询、论证。
-/

/- 南朝陵墓石刻保护工作中专业性较强的事项。专业性较强的保护事项需要同时经过专家咨询和论证。 -/
def expertProcedureMet (specialized consulted evaluated : Bool) : Bool :=
  !specialized || (consulted && evaluated)

theorem specializedMatterRequiresBothSteps (consulted evaluated : Bool) :
    expertProcedureMet true consulted evaluated = true ↔
      consulted = true ∧ evaluated = true := by
  cases consulted <;> cases evaluated <;> decide

example : expertProcedureMet true true true = true := by decide
example : expertProcedureMet true true false = false := by decide

/- 原文
第九条　本市南朝时期的陵墓石刻区域应当依法划定为地下文物埋藏区。经考古发现的南朝陵墓石刻相关不可移动文物，应当依法及时核定公布为文物保护单位或者登记公布为未定级不可移动文物。
-/

/- 经考古发现的南朝陵墓石刻相关不可移动文物。须依法及时核定公布为文物保护单位，或者登记公布为未定级不可移动文物。 -/
def relicPublicationMet (timely protectedDesignationPublished uncategorizedRegistrationPublished : Bool) : Bool :=
  timely && (protectedDesignationPublished || uncategorizedRegistrationPublished)

theorem archaeologicalRelicPublicationPaths (timely designated registered : Bool) :
    relicPublicationMet timely designated registered = true ↔
      timely = true ∧ (designated = true ∨ registered = true) := by
  cases timely <;> cases designated <;> cases registered <;> decide

example : relicPublicationMet true false true = true := by decide
example : relicPublicationMet true false false = false := by decide
example : relicPublicationMet false true false = false := by decide

end LocalLaw.«江苏省».«南京市».«南京市南朝陵墓石刻保护条例»
