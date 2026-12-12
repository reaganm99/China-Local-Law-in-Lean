import Std

/- 《中国（江苏）自由贸易试验区条例》
江苏省人民代表大会常务委员会 · 索引公布日 2021-01-15，施行日 2021-03-01
https://flk.npc.gov.cn/detail?id=ff808081777d07c501777f51a9fd0230
-/

namespace LocalLaw.«江苏省».«本级».«中国（江苏）自由贸易试验区条例»

/- 原文
第六条　对法律、法规未明确禁止或者限制的事项，鼓励自然人、法人和非法人组织在自贸试验区开展创新活动，充分激发市场主体活力。
-/

/- 对自然人、法人和非法人组织在自贸试验区开展创新活动的鼓励。本条鼓励的事项须无法律、法规明确禁止或限制。 -/
def innovationEncouragedByArticle (expresslyProhibited expresslyRestricted : Bool) : Bool :=
  !expresslyProhibited && !expresslyRestricted

theorem expressRestrictionExcludesEncouragement (prohibited : Bool) :
    innovationEncouragedByArticle prohibited true = false := by
  simp [innovationEncouragedByArticle]

example : innovationEncouragedByArticle false false = true := by decide
example : innovationEncouragedByArticle true false = false := by decide

/- 原文
第十四条　除国家和省规定以外，不得设置对片区管理机构的考核、检查和评比项目。对依照国家和省规定开展的考核、检查和评比，应当简化程序、减少频次。
-/

/- 针对片区管理机构设置考核、检查和评比项目。国家规定或省规定有依据时，不触发本条所设禁止；依规定开展时应简化程序、减少频次。 -/
def oversightProjectBarred (hasNationalBasis hasProvincialBasis : Bool) : Bool :=
  !(hasNationalBasis || hasProvincialBasis)

theorem projectsBarredWithoutEitherBasis (national provincial : Bool) :
    oversightProjectBarred national provincial = true ↔
      national = false ∧ provincial = false := by
  cases national <;> cases provincial <;> decide

example : oversightProjectBarred false false = true := by decide
example : oversightProjectBarred false true = false := by decide
example : oversightProjectBarred true false = false := by decide

end LocalLaw.«江苏省».«本级».«中国（江苏）自由贸易试验区条例»
