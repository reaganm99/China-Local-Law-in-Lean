import Std

/- 《盐城市物业管理条例》
盐城市人民代表大会常务委员会 · 索引公布日 2022-12-01，施行日 2023-02-01
https://flk.npc.gov.cn/detail?id=ff808181857bbb7601858522e8e212c2
-/

namespace LocalLaw.«江苏省».«盐城市».«盐城市物业管理条例»

/- 原文
第二十三条　业主或者其他利害关系人认为业主大会作出的决定违反法定程序的，可以向物业所在地的街道办事处（镇人民政府）提出异议，街道办事处（镇人民政府）应当及时核查。经核查确实违反法定程序并且可能影响表决结果的，应当责令限期改正或者撤销决定，并通告全体业主。
-/

/- 业主大会决定的程序异议。经核查确实违反法定程序并可能影响表决结果时，应责令限期改正或者撤销决定，并通告全体业主 -/
def correctiveOrderAndNotice (confirmedProcedureViolation possibleVoteEffect : Bool) : Bool :=
  confirmedProcedureViolation && possibleVoteEffect

theorem noCorrectiveTriggerWithoutPossibleEffect (violation : Bool) :
    correctiveOrderAndNotice violation false = false := by
  cases violation <;> rfl

example : correctiveOrderAndNotice true true = true := rfl
example : correctiveOrderAndNotice true false = false := rfl

/- 原文
第四十六条　业主大会设立前，需要利用共有部分进行经营的，应当在前期物业服务合同约定下列事项：
（一）同意物业服务人用于经营的业主共有部分以及场地范围；
（二）不同类型、不同场地经营项目的利用要求和收费标准；
（三）公共收益的财务管理要求、审计、公示以及查询办法。
未按照前款要求作出约定的，物业服务人不得将相关共有部分用于经营。
业主大会设立后，业主大会或者经授权的业主委员会应当与物业服务人对本条第一款所列事项重新约定。
-/

/- 业主大会设立前经营共有部分。前期物业服务合同须约定共有部分及范围、项目利用要求及收费标准、公共收益财务管理及相关办法，缺少规定约定时不得经营 -/
def preAssemblyOperatingBar (scopeTerms projectTerms revenueTerms : Bool) : Bool :=
  !(scopeTerms && projectTerms && revenueTerms)

theorem operatingBarWhenRevenueTermsMissing (scopeTerms projectTerms : Bool) :
    preAssemblyOperatingBar scopeTerms projectTerms false = true := by
  cases scopeTerms <;> cases projectTerms <;> rfl

example : preAssemblyOperatingBar true true true = false := rfl
example : preAssemblyOperatingBar true true false = true := rfl

end LocalLaw.«江苏省».«盐城市».«盐城市物业管理条例»
