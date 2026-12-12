import Std

/- 《上海市中华鲟保护管理条例》
上海市人民代表大会常务委员会 · 索引公布日 2020-05-14，施行日 2020-06-06
https://flk.npc.gov.cn/detail?id=ff808081736ba74201739dada33e1847
-/

namespace LocalLaw.«上海市».«上海市中华鲟保护管理条例»

/- 原文
第十九条　实施开发利用活动或者工程建设项目可能对中华鲟产生影响的，应当按照国家有关规定编制专题论证报告，并将其纳入环境影响报告书（表）。建设单位应当按照环境影响报告书（表）落实环保措施，控制环境影响。
建设项目的环境影响报告书（表）未依法经审批部门审查或者未予批准的，建设单位不得开工建设。
-/

/- 第十九条第二款中的建设项目开工限制。环境影响报告书（表）未经依法审查或者未获批准时，建设单位不得开工 -/
def constructionBarred (lawfullyReviewed approved : Bool) : Bool :=
  !lawfullyReviewed || !approved

theorem construction_bar_iff_review_or_approval_missing (lawfullyReviewed approved : Bool) :
    constructionBarred lawfullyReviewed approved = true ↔
      lawfullyReviewed = false ∨ approved = false := by
  cases lawfullyReviewed <;> cases approved <;> decide

example : constructionBarred true false = true := by decide
example : constructionBarred false true = true := by decide
example : constructionBarred true true = false := by decide

end LocalLaw.«上海市».«上海市中华鲟保护管理条例»
