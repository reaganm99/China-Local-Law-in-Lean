import Std

/- 《茂名市危险化学品道路运输管理条例》
茂名市人民代表大会常务委员会 · 索引公布日 2020-10-28，施行日 2021-02-01
https://flk.npc.gov.cn/detail?id=ff808081752b7d430176215a88274c34
-/

namespace LocalLaw.«广东省».«茂名市».«茂名市危险化学品道路运输管理条例»

/- 原文
第一条　为了加强危险化学品道路运输管理，保障人民群众生命、财产安全，保护环境，根据《中华人民共和国安全生产法》《中华人民共和国道路运输条例》《危险化学品安全管理条例》和其他有关法律、法规，结合本市实际，制定本条例。
-/

/- 立法目的。本条例兼顾加强管理、保障生命和财产安全以及环境保护。 -/
def statedAims (management life property environment : Bool) : Bool :=
  management && life && property && environment

theorem environment_required_for_stated_aims (management life property : Bool) :
    statedAims management life property false = false := by
  simp [statedAims]

example : statedAims true true true true = true := by decide
example : statedAims true true true false = false := by decide

/- 原文
第六条　市、区（县级市）人民政府应当将危险化学品道路运输管理工作所需经费纳入年度本级财政预算。
-/

/- 年度财政预算。市和区（县级市）人民政府分别将管理工作经费纳入年度本级财政预算。 -/
def budgetEntryValid (includesNeededFunds currentAnnualBudget sameGovernmentLevel : Bool) : Bool :=
  includesNeededFunds && currentAnnualBudget && sameGovernmentLevel

theorem wrong_level_excluded (included annual : Bool) :
    budgetEntryValid included annual false = false := by
  simp [budgetEntryValid]

example : budgetEntryValid true true true = true := by decide
example : budgetEntryValid true false true = false := by decide

end LocalLaw.«广东省».«茂名市».«茂名市危险化学品道路运输管理条例»
